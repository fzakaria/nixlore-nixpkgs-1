From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfs2btrfs: init at 20240115
Date: Fri, 22 Mar 2024 23:05:31 +0000
Message-ID: <297152.rc1536310776@nixpkgs.nixlore.dev>
In-Reply-To: <297152.patch.762fa71dcee4@nixpkgs.nixlore.dev>
References: <297152@nixpkgs.nixlore.dev> <297152.patch.762fa71dcee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297152#discussion_r1536310776
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfs2btrfs/package.nix b/pkgs/by-name/nt/ntfs2btrfs/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "ntfs2btrfs";
> +  version = "20240115";
> +
> +  nativeBuildInputs = [ cmake fmt lzo pkg-config zlib zstd ];
> +
> +  src = fetchFromGitHub {
> +    owner = "maharmstone";
> +    repo = pname;

```suggestion
    repo = "ntfs2btrfs";
```
