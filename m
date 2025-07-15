From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] instaloader: migrate to by-name
Date: Tue, 15 Jul 2025 14:07:13 +0000
Message-ID: <425127.rc2207605151@nixpkgs.nixlore.dev>
In-Reply-To: <425127.patch.31c1369438d1@nixpkgs.nixlore.dev>
References: <425127@nixpkgs.nixlore.dev> <425127.patch.31c1369438d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425127#discussion_r2207605151
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/instaloader/package.nix b/pkgs/by-name/in/instaloader/package.nix
> @@ -1,43 +1,39 @@
> [...]
>      owner = "instaloader";
>      repo = "instaloader";
>      tag = "v${version}";
> -    sha256 = "sha256-ZGCO5xNUwrQFsSaAiP1yffrkSN+Mxdtrw+Kve0s2t2E=";
> +    hash = "sha256-ZGCO5xNUwrQFsSaAiP1yffrkSN+Mxdtrw+Kve0s2t2E=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  build-system = [
```
