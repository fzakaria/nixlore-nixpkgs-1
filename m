From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 24.11 rename codeName to Vicuna
Date: Fri, 14 Jun 2024 00:13:16 +0000
Message-ID: <318511.c2166988196@nixpkgs.nixlore.dev>
In-Reply-To: <318511@nixpkgs.nixlore.dev>
References: <318511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318511#issuecomment-2166988196
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reasons didn't feel arbitrary; I meant moreso the process. This issue was opened, basically immedietly closed without much discussion, then opened again some time later with no apparent impetus, and then merged relatively quickly.
Maybe arbitrary isn't the best word; maybe random? The entire process of it getting merged happened while I was asleep, and given some of the responses, it wasn't particularly obvious whether the change was temporary, or permenant, etc. Yes it was stated that it would be changed back once fixed, but the comments on this pull request are plentiful so it would be easy to miss. 

It also didn't feel like the all of the dotnet tooling breaking made as big of a deal as maybe it should have. The PR was initially closed on the grounds that there wasn't a showstopper, which the dotnet tooling being unusable definitely would qualify for at least imo, so there seemed to be at least some misunderstanding there, and after that it took quite a while for someone to reopen the PR. While the change was made relatively quickly, and despite somewhat closely following this on github, I can't tell you where this issue fell through, and how it got picked up again, and I also can't quite tell how I could have raised importance for the issue aside from being loud and pinging semi-random people. Hence the feeling of it being a bit arbitrary. 

Having more triaging would likely help tremendously.
