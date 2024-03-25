From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't login as Admin to MediaWiki
Date: Mon, 25 Mar 2024 08:24:45 +0000
Message-ID: <290618.c2017452887@nixpkgs.nixlore.dev>
In-Reply-To: <290618@nixpkgs.nixlore.dev>
References: <290618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290618#issuecomment-2017452887
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With help from a random user on Matrix, we have discovered that this is simply another case of poor NixOS documentation. I'm very disappointed that this issue has gone on for over a month (and could have continued for how many more months?)

I know the devs are busy with many other things, but if someone knowledgeable would have kindly taken 10 minutes to simply install MediaWiki, then this could have been resolved very quickly. Instead, more time than that was wasted with Message replies between myself and @Mic92, and my project postponed for weeks. I'm a Nix newbie, but based on unfounded speculation, I took an hour out of my day to rule out the possibility of Regression. For what reason?? It makes no sense. **All the information needed to reproduce issue was in the OP.**

As stated in the OP

> I have tried logging in a "admin", "user", and "mediawiki".

THE SOLUTION:
Someone saying: Oh ye, hey you know that admin account? That's not admin, haha. The admin is "Wiki"

WTF- Wiki

As stated in the OP

> I have tried logging in a "admin", "user", and "mediawiki".

Hopefully my frustration is coming through without offense. There is no indication of admin named "Wiki" to be found anywhere. How could such a simple problem have failed to resolve on so many levels?

1. Not only did I fail to get help here.
2. Failure on NixOS Wiki. https://nixos.wiki/wiki/MediaWiki
3. Failure of Documentation.
4. Failure of community. As this solution has been solved by other NixOS users before, yet no one has reported it to Devs, nor corrected it on the NixOS Wiki. This issue has existed for how many years? Since at least 2021.

Credit goes to the community on NixOS Matrix chat. I got the solution there. REALLY smart and helpful people are on Matrix who answer many questions daily... But unfortunately, Matrix chat is ephemeral.

TO CONCLUDE:

While I'm very disappointed, I don't want to neglect all the incredible work all Devs are doing (and with little compensation). I'm very thankful for everything you do. You are true heroes in a world fought with non-free software. Without your devotion, NixOS and Linux would not exist.

I have a request. Please be careful not to take those of us who report bugs for granted. You know 99% of people never report any bugs. I'm in that 1% who often reports bugs. I'm not a developer. I'm not a Nix guru. Collecting proper information for you takes me a good deal of time, and I always try to write good reports with all necessary information. When you make a request of me to provide you more information, then I have to try to recreate the exact scenario to reproduce the problem, then add in those extra details you request. It takes a dummy like me a lot of time. A lot more time than it would take a expert such as yourself.
