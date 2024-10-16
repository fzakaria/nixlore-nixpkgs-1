From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenovo-legion: 0.0.12 -> 0.0.18 with patches in master
Date: Wed, 16 Oct 2024 08:08:23 +0000
Message-ID: <348417.c2416039968@nixpkgs.nixlore.dev>
In-Reply-To: <348417@nixpkgs.nixlore.dev>
References: <348417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348417#issuecomment-2416039968
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rebasing this PR and the [pyqt 6.8 update PR](https://github.com/NixOS/nixpkgs/pull/348697) on top of master, I could successfully build `lenovo-legion`, so it seems to me that we just need to wait until that's merged.

That's great. but yeah I got the thing working with pyqt5 with the following 
https://gist.github.com/Rexcrazy804/192aaf6673f89b624c6997f7ba9e4e08

it builds and runs successfully*
![image](https://github.com/user-attachments/assets/6d32fed3-38e5-4b2e-a7ab-f444561b0286)

\* I am currently not on my legion system so I can't see if the the program is able to read the data, but the gui stuff looks alright.

> I think it's just they forgot to remove pyqt5 from the list of dependencies. The actual codebase switch to pyqt6 happened much earlier in https://github.com/johnfanv2/LenovoLegionLinux/commit/f5cf184d5faf80a26bb9d430df0d1a2cf2563c10

yeah its mostly just changes to the deploy/ folders that contained instructions for build dependencies for the other distros and some minor changes to the gui.py file. We could make an inverse patch to get it working.
