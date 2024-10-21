From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-lfs-transfer: init at 0.1.0-unstable-2024-10-07
Date: Mon, 21 Oct 2024 07:16:36 +0000
Message-ID: <350130.rc1808228503@nixpkgs.nixlore.dev>
In-Reply-To: <350130.patch.539e4e2733a8@nixpkgs.nixlore.dev>
References: <350130@nixpkgs.nixlore.dev> <350130.patch.539e4e2733a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350130#discussion_r1808228503
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-lfs-transfer/package.nix b/pkgs/by-name/gi/git-lfs-transfer/package.nix
> @@ -0,0 +1,26 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +buildGoModule {
> +  pname = "git-lfs-transfer";
> +  version = "unstable-2024-10-07";

```suggestion
  version = "0.1.0-unstable-2024-10-07";
```

[Version should start with a digit](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning), last version was 0.1.0.
