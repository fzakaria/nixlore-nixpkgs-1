From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {python3Packages.}pwndbg: remove
Date: Mon, 10 Feb 2025 07:27:16 +0000
Message-ID: <380600.rc1948513431@nixpkgs.nixlore.dev>
In-Reply-To: <380600.patch.4f0353c207a8@nixpkgs.nixlore.dev>
References: <380600@nixpkgs.nixlore.dev> <380600.patch.4f0353c207a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380600#discussion_r1948513431
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1164,6 +1164,7 @@ mapAliases {
>    protonvpn-gui_legacy = throw "protonvpn-gui_legacy source code was removed from upstream. Use protonvpn-gui instead."; # Added 2024-10-12
>    proxmark3-rrg = proxmark3; # Added 2023-07-25
>    psensor = throw "'psensor' has been removed due to lack of maintenance upstream. Consider using 'mission-center', 'resources' or 'monitorets' instead"; # Added 2024-09-14
> +  pwndbg = throw "'pwndbg' has been removed due to dependency version incompatibilities that are infeasible to maintain in nixpkgs. Use the downstream flake that pwndbg provides instead"; # Added 2025-02-09

Maybe providing a link to the downstream flake would be useful to users.
