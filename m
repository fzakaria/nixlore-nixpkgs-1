From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: fix syntax error causing patches to not be applied
Date: Tue, 06 May 2025 20:00:54 +0000
Message-ID: <404700.c2855791540@nixpkgs.nixlore.dev>
In-Reply-To: <404700@nixpkgs.nixlore.dev>
References: <404700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404700#issuecomment-2855791540
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/amarshall/nixpkgs/blob/9a35e88613124de6ec97337779ab16f9da0739de/pkgs/applications/networking/browsers/librewolf/librewolf.nix#L22

This is also broken, should be `$patch_name` - but that only impacts logging, not functionality, so less critical.
