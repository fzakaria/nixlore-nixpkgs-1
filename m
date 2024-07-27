From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ext4fuse: init at 0.1.3
Date: Sat, 27 Jul 2024 18:04:23 +0000
Message-ID: <330431.rc1693998309@nixpkgs.nixlore.dev>
In-Reply-To: <330431.patch.9f1c9a3ca4bb@nixpkgs.nixlore.dev>
References: <330431@nixpkgs.nixlore.dev> <330431.patch.9f1c9a3ca4bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330431#discussion_r1693998309
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/ext4fuse/package.nix b/pkgs/by-name/ex/ext4fuse/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "EXT4 implementation for FUSE";
> +    mainProgram = "ext4fuse";
> +    homepage = "https://github.com/gerard/ext4fuse/tree/v0.1.3";

```suggestion
    homepage = "https://github.com/gerard/ext4fuse";
```
