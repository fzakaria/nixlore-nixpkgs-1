From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mars: cleanup
Date: Thu, 13 Mar 2025 09:20:51 +0000
Message-ID: <389383.rc1993096964@nixpkgs.nixlore.dev>
In-Reply-To: <389383.patch.fc12525b0c9e@nixpkgs.nixlore.dev>
References: <389383@nixpkgs.nixlore.dev> <389383.patch.fc12525b0c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389383#discussion_r1993096964
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mars/package.nix b/pkgs/by-name/ma/mars/package.nix
> @@ -3,31 +3,36 @@
> [...]
> -  version = "unstable-17.10.2021";
> +  version = "0-unstable-2021-10-17";
>  
>    src = fetchFromGitHub {
>      owner = "thelaui";
>      repo = "M.A.R.S.";
>      rev = "84664cda094efe6e49d9b1550e4f4f98c33eefa2";
>      sha256 = "sha256-SWLP926SyVTjn+UT1DCaJSo4Ue0RbyzImVnlNJQksS0=";

```suggestion
    hash = "sha256-SWLP926SyVTjn+UT1DCaJSo4Ue0RbyzImVnlNJQksS0=";
```
