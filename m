From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] khal: override urwid
Date: Mon, 29 Jan 2024 09:01:12 +0000
Message-ID: <283495.rc1469266704@nixpkgs.nixlore.dev>
In-Reply-To: <283495.rc1465634284@nixpkgs.nixlore.dev>
References: <283495@nixpkgs.nixlore.dev> <283495.rc1465634284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283495#discussion_r1469266704
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
> @@ -6,27 +6,49 @@
> [...]
> +    rev = "refs/tags/v${version}";
>      hash = "sha256-yI33pB/t+UISvSbLUzmsZqBxLF6r8R3j9iPNeosKcYw=";
>    };
>  
>    nativeBuildInputs = [
>      glibcLocales
>      installShellFiles
>    ] ++ (with python3.pkgs; [

Addresses with https://github.com/NixOS/nixpkgs/pull/284733
