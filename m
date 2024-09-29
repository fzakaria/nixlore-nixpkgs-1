From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Sun, 29 Sep 2024 22:45:57 +0000
Message-ID: <345192.rc1780195386@nixpkgs.nixlore.dev>
In-Reply-To: <345192.patch.9279ecc1c483@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev> <345192.patch.9279ecc1c483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#discussion_r1780195386
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/xen/default.nix b/pkgs/build-support/xen/default.nix
> @@ -103,11 +107,22 @@ let
> [...]
>      latest
> +    genericPatchList
>      pkg
>      ;
>  
>    # Mark versions older than minSupportedVersion as EOL.
> -  minSupportedVersion = "4.17";
> +  minSupportedVersion = "4.16";

```suggestion
  minSupportedVersion = "4.18";
```
