From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bat: 0.24.0 -> 0.25.0
Date: Thu, 09 Jan 2025 06:25:14 +0000
Message-ID: <371913.rc1908226164@nixpkgs.nixlore.dev>
In-Reply-To: <371913.patch.adf873d0ab27@nixpkgs.nixlore.dev>
References: <371913@nixpkgs.nixlore.dev> <371913.patch.adf873d0ab27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371913#discussion_r1908226164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
> @@ -103,6 +103,7 @@ let
>        license = with licenses; [ mit ];
>        maintainers = with maintainers; [ bbigras ];
>        platforms = platforms.all;
> +      broken = true;

```suggestion
      # not compatible with bat 0.25.0
      broken = true;
```
