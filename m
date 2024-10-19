From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lubelogger: init
Date: Sat, 19 Oct 2024 02:14:16 +0000
Message-ID: <335653.c2423480953@nixpkgs.nixlore.dev>
In-Reply-To: <335653@nixpkgs.nixlore.dev>
References: <335653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335653#issuecomment-2423480953
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lyndeno It did just occur to me that instead of checking for the existence of `.nixos-lubelogger-contentroot-copied`, you could embed some version information as well (either in the filename or contents of the file) and re-copy the contentroot from the new version of lubelogger. Obviously a union mount would be preferable, but that could be a future direction.

Also, I want to make clear that I'm not actively working on this PR — I'm happy to answer questions if I can, but I won't be pushing this forward
