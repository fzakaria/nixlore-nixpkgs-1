From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-list: init at 2.3
Date: Mon, 28 Oct 2024 03:20:18 +0000
Message-ID: <351468.rc1818325664@nixpkgs.nixlore.dev>
In-Reply-To: <351468.patch.58893dc7e136@nixpkgs.nixlore.dev>
References: <351468@nixpkgs.nixlore.dev> <351468.patch.58893dc7e136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351468#discussion_r1818325664
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btrfs-list/package.nix b/pkgs/by-name/bt/btrfs-list/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Get a nice tree-style view of your btrfs subvolumes/snapshots, including their size, à la 'zfs list'";
> +    homepage = "https://github.com/speed47/btrfs-list";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with lib.maintainers; [ asymmetric ];
> +    mainProgram = "btrfs-list";

```suggestion
    mainProgram = "btrfs-list";
    platforms = lib.platforms.linux;
```
