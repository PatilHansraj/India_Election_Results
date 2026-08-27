CREATE TABLE constituencywise_details(
S_N int,
Candidate varchar(100),
Party varchar(100),
EVM_Votes int,
Postal_Votes int,
Total_Votes int,
of_Votes float,
Constituency_ID varchar(100)
);

CREATE TABLE constituencywise_results(
S_No int,
Parliament_Constituency varchar(100),
Constituency_Name varchar(100),
Winning_Candidate varchar(150),	
Total_Votes int,
Margin int,
Constituency_ID varchar(100) PRIMARY KEY,
Party_ID int,
FOREIGN KEY (Party_ID) REFERENCES partywise_results(Party_ID),
FOREIGN KEY (Parliament_Constituency) REFERENCES statewise_results(Parliament_Constituency)
);

CREATE TABLE partywise_results(
Party varchar(100),
Won int,
Party_ID int PRIMARY KEY
);

CREATE TABLE states(
State_ID varchar(100) PRIMARY KEY,
State varchar(100)
);

CREATE TABLE statewise_results(
Constituency varchar(100),
Const_No int,
Parliament_Constituency varchar(100) PRIMARY KEY,
Leading_Candidate varchar(100),
Trailing_Candidate varchar(100),
Margin int,
Status varchar(100),
State_ID varchar(100),
State varchar(100),
FOREIGN KEY (State_ID) REFERENCES states(State_ID)
);



