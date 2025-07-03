From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Thu, 03 Jul 2025 10:06:26 +0000
Message-ID: <406725.rc2182392520@nixpkgs.nixlore.dev>
In-Reply-To: <406725.r2982518166@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.r2982518166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2182392520
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,200 @@
> [...]
> +
> +  meta = {
> +    description = "NordVPN application for Linux.";
> +    longDescription = ''
> +      NordVPN application for Linux.
> +      This package currently does not support meshnet.
> +      Additionally, if using firewall via `networking.firewall.enable = true;`,
> +      then should set `networking.firewall.checkReversePath` to either `"loose"` or `false`.

I suggest to only mention `"loose"` to not encourage users to completely drop it.
