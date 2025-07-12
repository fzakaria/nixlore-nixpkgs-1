From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arcan: disable tracy by default
Date: Sat, 12 Jul 2025 22:30:16 +0000
Message-ID: <421250.rc2202960260@nixpkgs.nixlore.dev>
In-Reply-To: <421250.patch.b586af0af73c@nixpkgs.nixlore.dev>
References: <421250@nixpkgs.nixlore.dev> <421250.patch.b586af0af73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421250#discussion_r2202960260
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
> @@ -53,7 +53,7 @@
>    useStaticLibuvc ? true,
>    useStaticOpenAL ? true,
>    useStaticSqlite ? true,
> -  useTracy ? true,
> +  useTracy ? false,

```suggestion
  # Useful for bebugging purposes only;
  # upstream recommends disabling by default
  useTracy ? false,
```
