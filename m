From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlpath: mark as broken
Date: Sun, 26 Nov 2023 17:58:24 +0000
Message-ID: <270193.rc1405442830@nixpkgs.nixlore.dev>
In-Reply-To: <270193.rc1405436008@nixpkgs.nixlore.dev>
References: <270193@nixpkgs.nixlore.dev> <270193.rc1405436008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270193#discussion_r1405442830
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yamlpath/default.nix b/pkgs/development/tools/yamlpath/default.nix
> @@ -46,5 +46,6 @@ python3.pkgs.buildPythonApplication rec {
>       '';
>      license = licenses.isc;
>      maintainers = with maintainers; [ Flakebi ];
> +    broken = true;

Makes sense. Thanks! :)
