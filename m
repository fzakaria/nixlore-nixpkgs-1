From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sfcgal: 2.0.0 -> 2.1.0
Date: Wed, 04 Jun 2025 10:57:29 +0000
Message-ID: <413849.rc2126312069@nixpkgs.nixlore.dev>
In-Reply-To: <413849.patch.766e53e84408@nixpkgs.nixlore.dev>
References: <413849@nixpkgs.nixlore.dev> <413849.patch.766e53e84408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413849#discussion_r2126312069
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfcgal/package.nix b/pkgs/by-name/sf/sfcgal/package.nix
> @@ -11,13 +11,13 @@
> [...]
>    pname = "sfcgal";
> -  version = "2.0.0";
> +  version = "2.1.0";
>  
>    src = fetchFromGitLab {
>      owner = "sfcgal";
>      repo = "SFCGAL";
>      rev = "refs/tags/v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
