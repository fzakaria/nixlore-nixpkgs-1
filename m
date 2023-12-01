From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snowmachine: 1.0.1 -> 2.0.1
Date: Fri, 01 Dec 2023 03:24:26 +0000
Message-ID: <271347.c1835394857@nixpkgs.nixlore.dev>
In-Reply-To: <271347@nixpkgs.nixlore.dev>
References: <271347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271347#issuecomment-1835394857
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Gerg-L ok, I made most of those changes. I'm not sure what all is necessary to migrate it to the new location. Do I just move it to `pkgs/by-name/sn/snowmachine`?

you move `/pkgs/applications/misc/snowmachine/default.nix` to `/pkgs/by-name/sn/snowmachine/package.nix`
and then modify line 41694 of `/pkgs/top-level/all-packages.nix` to reflect the new location
