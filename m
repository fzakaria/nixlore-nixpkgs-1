From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin_latest: 7.5.1 -> 8.0.0
Date: Mon, 05 Feb 2024 21:00:26 +0000
Message-ID: <285888.rc1478904003@nixpkgs.nixlore.dev>
In-Reply-To: <285888.rc1478621746@nixpkgs.nixlore.dev>
References: <285888@nixpkgs.nixlore.dev> <285888.rc1478621746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285888#discussion_r1478904003
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -791,6 +791,7 @@ mapAliases ({
>    openvpn_24 = throw "openvpn_24 has been removed, because it went EOL. 2.5.x or newer is still available"; # Added 2023-01-23
>    orchis = orchis-theme; # Added 2021-06-09
>    oni2 = throw "oni2 was removed, because it is unmaintained and was abandoned years ago."; #Added 2024-01-15
> +  onlyoffice-bin_7_5 = throw "onlyoffice-bin_7_5 has been renamed to onlyoffice-bin_latest (and updated from 7.5.x)"; # Added 2024-02-03

oh yes whoops
