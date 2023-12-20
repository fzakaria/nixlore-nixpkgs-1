From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: epson-escpr2
Date: Wed, 20 Dec 2023 23:02:11 +0000
Message-ID: <275717.c1865254530@nixpkgs.nixlore.dev>
In-Reply-To: <275717@nixpkgs.nixlore.dev>
References: <275717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275717#issuecomment-1865254530
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a community tool that help in tracking the channel settlements. 
For the PR on unstable this is the url https://nixpk.gs/pr-tracker.html?pr=275009 (be aware that it needs a quite long loading time). 
Depending on how your system is set up (e.G flakes vs channels) you can pull just the package in. 
I just googled shortly for a blog post that is covering that topic (https://astrid.tech/2022/11/03/0/overlay-nixpkgs-pr/)
On channels setup you may either add a channel or just fetch that and build the driver out of that.
Possibly this wiki page could be helpful in archiving it https://wiki.nixos.org/wiki/FAQ/Pinning_Nixpkgs
