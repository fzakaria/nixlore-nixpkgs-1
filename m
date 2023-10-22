From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 22.2.2 -> 23.2.2
Date: Sun, 22 Oct 2023 03:51:43 +0000
Message-ID: <262442.c1773985623@nixpkgs.nixlore.dev>
In-Reply-To: <262442@nixpkgs.nixlore.dev>
References: <262442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262442#issuecomment-1773985623
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#232348 (comment)](https://github.com/NixOS/nixpkgs/pull/232348#issuecomment-1679848322)
> 
> I guess we should simply drop this package and package the binaries instead.

Yeah... I was looking at what it would take to make the maven dependencies reproducible and it seemed like we need to either create a custom patch for each of the pom.xml and define their versions properly.... just from the bit of reading I did anyways, haven't managed a maven project on nix.
