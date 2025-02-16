From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] surrealdb: 2.0.2 -> 2.2.0
Date: Sun, 16 Feb 2025 12:39:20 +0000
Message-ID: <382512.rc1957316505@nixpkgs.nixlore.dev>
In-Reply-To: <382512.patch.825a12f18037@nixpkgs.nixlore.dev>
References: <382512@nixpkgs.nixlore.dev> <382512.patch.825a12f18037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382512#discussion_r1957316505
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
> @@ -5,29 +5,23 @@
> [...]
>    pname = "surrealdb";
> -  version = "2.0.2";
> +  version = "2.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "surrealdb";
>      repo = "surrealdb";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```

While you're at it.
