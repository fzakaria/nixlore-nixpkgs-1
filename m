From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Wed, 08 Jan 2025 13:53:12 +0000
Message-ID: <368739.c2577726372@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2577726372
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, so your system profile is not too large… do you have a large user profile? Or is the large thing on `/` actually something else? (Is it a PostgreSQL database by any chance? Because there you also have migrations needing extra space…)

I have only 2 profiles and 1 of them is deleted,
as for any large thing on /
I think i might have found some anomaly 

In the mean while i have also fixed the issue somehow on unable to take ss (which is not notable)

Anyway here is the ss
![image](https://github.com/user-attachments/assets/9d5fc7c9-5a65-483c-81c7-1618d497985b)

The size over here is more than partition itself.

As for your other question
I don't have PostgreSQL database anywhere (yet)

> Re: PRs — one is a large rebuild around Python (Python packages tend to be updated in large batches, people who are not normally maintaining this set of things are reluctant to make a decision about making an exception); another is where you have recently asked for an opinion of a specific committer. Being an addition of not-too-well-known unfree package doesn't help either (in the sense of how many people care about this kind of things)

Ahh I see, 
It makes perfect sense,
I didn't think about that, like at all.
What do you think? Should i close that pull request, keep it like that, maybe ask someone else, wait for a week etc?

Sorry I wasn't gonna involve that into here but just recently realised merge conflicts slowly appear when someone else updates it and i need to rechange it again so there wont be any conflicts, which is a hassle and i believed you would at least state what i am doing wrong..
