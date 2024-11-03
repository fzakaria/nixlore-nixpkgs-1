From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Sun, 03 Nov 2024 09:48:54 +0000
Message-ID: <353086.rc1826932772@nixpkgs.nixlore.dev>
In-Reply-To: <353086.rc1826712624@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev> <353086.rc1826712624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#discussion_r1826932772
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-export/package.nix b/pkgs/by-name/si/signal-export/package.nix
> @@ -25,6 +26,8 @@ python3.pkgs.buildPythonApplication rec {
>      emoji
>      markdown
>      pysqlcipher3
> +    rich

:+1: 
We get it indirectly via typer. I found it in requirements.lock and didn't pay attention that it is an indirect dependency. I remove it.
