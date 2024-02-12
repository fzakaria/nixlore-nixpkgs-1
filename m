From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] golangci-lint: 1.55.2 -> 1.56.1
Date: Mon, 12 Feb 2024 09:43:56 +0000
Message-ID: <288247.rc1485933641@nixpkgs.nixlore.dev>
In-Reply-To: <288247.rc1485927877@nixpkgs.nixlore.dev>
References: <288247@nixpkgs.nixlore.dev> <288247.rc1485927877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288247#discussion_r1485933641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/golangci-lint/default.nix b/pkgs/development/tools/golangci-lint/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "1.56.1";
>  
>    src = fetchFromGitHub {
>      owner = "golangci";
>      repo = "golangci-lint";
>      rev = "v${version}";
> -    hash = "sha256-DO71wfDmCuziEcsme1g1uNIl3MswA+EkQcYzOYHbG+I=";
> +    hash = "sha256-6mwdDi9ltEKpDNa+GPEHiJdQO8csUg6MnuyiKQ02B80";

I am surprised this works but we should add the = back if the hash nix gave us had it.

Interesting, nix adds this somehow internally.
```
specified: sha256-6mwdDi9ltEKpDNa+GPEHiJdQO8csUg6MnuyiKQ03B80=
```
