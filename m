From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icloudpd: 1.26.1 -> 1.27.0
Date: Mon, 24 Feb 2025 11:01:39 +0000
Message-ID: <384719.rc1967417889@nixpkgs.nixlore.dev>
In-Reply-To: <384719.patch.d78c223017b8@nixpkgs.nixlore.dev>
References: <384719@nixpkgs.nixlore.dev> <384719.patch.d78c223017b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384719#discussion_r1967417889
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
> @@ -9,14 +9,14 @@
> [...]
> -  version = "1.26.1";
> +  version = "1.27.0";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "icloud-photos-downloader";
>      repo = "icloud_photos_downloader";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
