From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-doc: 0.6.4 -> 0.6.5
Date: Sun, 04 Feb 2024 23:20:54 +0000
Message-ID: <286218.rc1477479026@nixpkgs.nixlore.dev>
In-Reply-To: <286218.rc1477185006@nixpkgs.nixlore.dev>
References: <286218@nixpkgs.nixlore.dev> <286218.rc1477185006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286218#discussion_r1477479026
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-doc/default.nix b/pkgs/tools/package-management/nix-doc/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "0.6.5";
>  
>    src = fetchFromGitHub {
>      rev = "v${version}";
>      owner = "lf-";
>      repo = "nix-doc";
> -    sha256 = "sha256-yL0oG0NiQ7OdGQ/kZxQbSbNphKapu5HBFNP5E2fVe+Y=";
> +    sha256 = "sha256-9cuNzq+CBA2jz0LkZb7lh/WISIlKklfovGBAbSo1Mgk=";

In my personal opinion this sha256->hash migration being gone about by bothering individual maintainers piecemeal, without any explicit writing down of a real deprecation or migration plan, or indeed auto migrating the entire code base, is the wrong way of going about it. Implementing tooling to either require migration in a pr check or do it automatically for you is something the nixpkgs architecture team should be doing.

Thanks for the feedback, I'm declining to take action on it absent policy.
