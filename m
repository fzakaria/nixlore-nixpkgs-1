From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] laravel: 5.9.2 -> 5.14.0
Date: Tue, 18 Mar 2025 12:32:05 +0000
Message-ID: <385030.rc2000944069@nixpkgs.nixlore.dev>
In-Reply-To: <385030.patch.d5a490df50f8@nixpkgs.nixlore.dev>
References: <385030@nixpkgs.nixlore.dev> <385030.patch.d5a490df50f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385030#discussion_r2000944069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/laravel/package.nix b/pkgs/by-name/la/laravel/package.nix
> @@ -3,28 +3,37 @@
>    fetchFromGitHub,
>    makeWrapper,
>    php,
> +  nodejs ? nodejs,

```suggestion
  nodejs,
```
that is not doing what you think it is
