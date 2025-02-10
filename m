From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {python3Packages.}pwndbg: remove
Date: Mon, 10 Feb 2025 07:27:26 +0000
Message-ID: <380600.rc1948513565@nixpkgs.nixlore.dev>
In-Reply-To: <380600.patch.4f0353c207a8@nixpkgs.nixlore.dev>
References: <380600@nixpkgs.nixlore.dev> <380600.patch.4f0353c207a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380600#discussion_r1948513565
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -467,6 +467,7 @@ mapAliases ({
>    pur = throw "pur has been renamed to pkgs.pur"; # added 2021-11-08
>    pushbullet = pushbullet-py;  # Added 2022-10-15
>    Pweave = pweave; # added 2023-02-19
> +  pwndbg = throw "'pwndbg' has been removed due to dependency version incompatibilities that are infeasible to maintain in nixpkgs. Use the downstream flake that pwndbg provides instead"; # Added 2025-02-09

Same here: should we put a link here?
