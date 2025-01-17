From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 2.13.5 -> 2.14.4
Date: Fri, 17 Jan 2025 23:52:38 +0000
Message-ID: <374655.rc1920881456@nixpkgs.nixlore.dev>
In-Reply-To: <374655.rc1920866287@nixpkgs.nixlore.dev>
References: <374655@nixpkgs.nixlore.dev> <374655.rc1920866287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374655#discussion_r1920881456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -220,6 +215,7 @@ python.pkgs.buildPythonApplication rec {
>        python-ipware
>        python-magic
>        pyzbar
> +      qrcode

I think we want to wait on #374674 for that but I think I get that done by tomorrow.
