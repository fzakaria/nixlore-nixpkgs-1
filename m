From: "j1nxie" <j1nxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfs2btrfs: init at 20240115
Date: Sat, 23 Mar 2024 04:42:17 +0000
Message-ID: <297152.rc1536560006@nixpkgs.nixlore.dev>
In-Reply-To: <297152.rc1536310776@nixpkgs.nixlore.dev>
References: <297152@nixpkgs.nixlore.dev> <297152.rc1536310776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297152#discussion_r1536560006
X-GitHub-Login: j1nxie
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

for this, i think i already defined `pname` as the repo name anyway, isn't it better to do `repo = pname` so i have one less line to think about, in case the repo name (and along with it, probably the binary + package name) changes?
