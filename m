From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.15.1 -> 0.17.0
Date: Tue, 18 Jun 2024 02:55:15 +0000
Message-ID: <314728.rc1643667438@nixpkgs.nixlore.dev>
In-Reply-To: <314728.patch.afc31073a3bb@nixpkgs.nixlore.dev>
References: <314728@nixpkgs.nixlore.dev> <314728.patch.afc31073a3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314728#discussion_r1643667438
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1398,7 +1398,7 @@ mapAliases ({
>    xineLib = xine-lib; # Added 2021-04-27
>    xineUI = xine-ui; # Added 2021-04-27
>    xmlada = gnatPackages.xmlada; # Added 2024-02-25
> -  xonsh-unwrapped = xonsh.passthru.unwrapped;
> +  xonsh-unwrapped = python3Packages.xonsh;

Needs `# Added <date>`
