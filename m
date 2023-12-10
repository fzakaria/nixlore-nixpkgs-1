From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overview of the Apple source releases bump
Date: Sun, 10 Dec 2023 22:13:59 +0000
Message-ID: <273425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273425
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apple's source releases are only guaranteed to be compatible when they are part of a system release. Bumping all the packages together makes for a big diff that's hard to review.

To deal with this I'm bumping all the packages in a topological order. Since updating packages one by one isn't really an option I'm adding them in a separate attribute set. Once everything's merged we can switch over, hopefully requiring little more review effort.

I'll be opening PRs gradually and adding them to this list to preserve some overview.


- [ ] #272998
- [ ] #272999
- [ ] #273003
- [ ] #273006
- [ ] #273009
- [x] #273010 
- [ ] #273011 
- [ ] #273012 
- [ ] #273013 
- [ ] #273014 
- [ ] #273015
- [ ] #273016 
  - [ ] #273017

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273425
