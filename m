From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.anova-wifi: init at 0.10.3
Date: Thu, 14 Dec 2023 13:24:34 +0000
Message-ID: <274149.rc1426714966@nixpkgs.nixlore.dev>
In-Reply-To: <274149.patch.7e6bc49753eb@nixpkgs.nixlore.dev>
References: <274149@nixpkgs.nixlore.dev> <274149.patch.7e6bc49753eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274149#discussion_r1426714966
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anova-wifi/default.nix b/pkgs/development/python-modules/anova-wifi/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  version = "0.10.3";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "Lash-L";
> +    repo = lib.replaceStrings ["-"] ["_"] pname;

A simple string would have done it, you know? :zany_face:
