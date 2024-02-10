From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] theharvester: add ujson dependency
Date: Sat, 10 Feb 2024 08:00:18 +0000
Message-ID: <287622.rc1485005553@nixpkgs.nixlore.dev>
In-Reply-To: <287622.patch.890d388ca76a@nixpkgs.nixlore.dev>
References: <287622@nixpkgs.nixlore.dev> <287622.patch.890d388ca76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287622#discussion_r1485005553
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/theharvester/default.nix b/pkgs/tools/security/theharvester/default.nix
> @@ -47,6 +47,7 @@ python3.pkgs.buildPythonApplication rec {
>      shodan
>      slowapi
>      starlette
> +    ujson

`ujson` is already present (line 40).
