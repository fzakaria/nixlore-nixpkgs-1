From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Tue, 08 Apr 2025 11:35:04 +0000
Message-ID: <394620.c2786143036@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2786143036
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nix.dev/manual/nix/2.28/language/builtins.html#builtins-placeholder also seems to return the 'different' out path when rebuilding without a sandbox. I wonder if it'd make sense to propose a change in upstream nix to have `placeholder` return the original path when rebuilding.
