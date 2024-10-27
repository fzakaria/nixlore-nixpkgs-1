From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-list: init at 2.3
Date: Sun, 27 Oct 2024 15:08:50 +0000
Message-ID: <351468.rc1818120700@nixpkgs.nixlore.dev>
In-Reply-To: <351468.patch.58893dc7e136@nixpkgs.nixlore.dev>
References: <351468@nixpkgs.nixlore.dev> <351468.patch.58893dc7e136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351468#discussion_r1818120700
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btrfs-list/package.nix b/pkgs/by-name/bt/btrfs-list/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    cp btrfs-list $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Get a nice tree-style view of your btrfs subvolumes/snapshots, including their size, à la 'zfs list'";
> +    homepage = "https://github.com/speed47/btrfs-list";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ asymmetric ];

```suggestion
  meta = {
    description = "Get a nice tree-style view of your btrfs subvolumes/snapshots, including their size, à la 'zfs list'";
    homepage = "https://github.com/speed47/btrfs-list";
    license = lib.licenses.gpl2Only;
    maintainers = with lib.maintainers; [ asymmetric ];
```
