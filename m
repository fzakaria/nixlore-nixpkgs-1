From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_28: 2.28.1 -> 2.28.2
Date: Fri, 25 Apr 2025 07:19:47 +0000
Message-ID: <401038.c2829577349@nixpkgs.nixlore.dev>
In-Reply-To: <401038@nixpkgs.nixlore.dev>
References: <401038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401038#issuecomment-2829577349
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pushed the fix. But I think we actually want to wait for [NixOS/nix#13082](https://github.com/NixOS/nix/pull/13082)

Actually, I want to take https://github.com/NixOS/nix/pull/13082 a bit slower i.e. also add a regression test to it. For the other fixes we have in 2.28.2, I think it would be still worth to go ahead merging this.
