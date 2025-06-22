From: "eleloi" <eleloi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccusage: init at 15.2.0
Date: Sun, 22 Jun 2025 20:29:25 +0000
Message-ID: <418299.c2994432526@nixpkgs.nixlore.dev>
In-Reply-To: <418299@nixpkgs.nixlore.dev>
References: <418299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418299#issuecomment-2994432526
X-GitHub-Login: eleloi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @eleloi, I get a ccusage build error w/ when running `nix-review pr 418299` off your commit... maybe check if this also works for you.

@deftdawg, I tried three things:

- build the package in local with `nix-build -A ccusage`, result :heavy_check_mark: 
- add the forked nixpgs github repo to my flake.nix as a custom source, and install ccusage from there, it works :heavy_check_mark: 
- try `nix-review pr 418299` (didn't knew that think, tanks), result :heavy_check_mark: 

So, I think the hash is ok
