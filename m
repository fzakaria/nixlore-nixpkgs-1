From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfs2btrfs: init at 20240115
Date: Sat, 23 Mar 2024 16:46:39 +0000
Message-ID: <297152.rc1536660498@nixpkgs.nixlore.dev>
In-Reply-To: <297152.patch.762fa71dcee4@nixpkgs.nixlore.dev>
References: <297152@nixpkgs.nixlore.dev> <297152.patch.762fa71dcee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297152#discussion_r1536660498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfs2btrfs/package.nix b/pkgs/by-name/nt/ntfs2btrfs/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  meta = {
> +    description = "A CLI tool which does in-place conversion of Microsoft's NTFS filesystem to the open-source filesystem Btrfs";
> +    homepage = "https://github.com/maharmstone/ntfs2btrfs";
> +    license = with lib.licenses; [ gpl2Only ];
> +    maintainers = with lib.maintainers; [ j1nxie ];
> +    mainProgram = "ntfs2btrfs";
> +    platforms = lib.platforms.all;
> +    badPlatforms = [ "x86_64-darwin" "i686-darwin" "aarch64-darwin" "arm7a-darwin" ];

```suggestion
    platforms = lib.platforms.linux;
```
this is cleaner
