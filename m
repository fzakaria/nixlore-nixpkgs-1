From: "ZMon3y" <ZMon3y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopro-tool: init at 0-unstable-2024-04-18
Date: Mon, 17 Feb 2025 15:49:20 +0000
Message-ID: <382151.c2663494889@nixpkgs.nixlore.dev>
In-Reply-To: <382151@nixpkgs.nixlore.dev>
References: <382151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382151#issuecomment-2663494889
X-GitHub-Login: ZMon3y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossComputerGuy Thanks so much for all your help so far. I am very new to nix language and this is my first attempt at contributing. 

I have squashed the commits (and I have another one locally to make sure the commit msg matches the title of this PR). 

Before I push again I want to resolve some of the failing checks. 
One thing I did is change the filename from default.nix to package.nix (in an attempt to fix some failing checks and to match what I'm seeing the other tools have in this area). 
But now I can't build the package or run my test locally:
`[nix-shell:~/gitrepos/nixpkgs/pkgs/by-name/go/gopro-tool]$ nix-build -A gopro-tool
error: opening file '/home/matt/gitrepos/nixpkgs/pkgs/by-name/go/gopro-tool/default.nix': No such file or directory`
`[nix-shell:~/gitrepos/nixpkgs/pkgs/by-name/go/gopro-tool]$ nix-build -A nixosTests.gopro-tool
error: opening file '/home/matt/gitrepos/nixpkgs/pkgs/by-name/go/gopro-tool/default.nix': No such file or directory`
