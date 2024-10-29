From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: init at 3.7.0
Date: Tue, 29 Oct 2024 12:05:45 +0000
Message-ID: <295634.rc1820668687@nixpkgs.nixlore.dev>
In-Reply-To: <295634.rc1820642512@nixpkgs.nixlore.dev>
References: <295634@nixpkgs.nixlore.dev> <295634.rc1820642512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295634#discussion_r1820668687
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mieru/package.nix b/pkgs/by-name/mi/mieru/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "enfein";
> +    repo = "mieru";
> +    rev = "v${version}";
> +    hash = "sha256-VFQWiihwd0YiLpgTxKUjVd+IkGivsa4jI/jb5ckjFt8=";
> +  };
> +
> +  vendorHash = "sha256-u+faZ5KQQB2U8CdksZ4rqqPrOzxnlHOGHL7tAJobJ18=";

> hash mismatch

I dont think so, since I rebuild on local and https://github.com/NixOS/nixpkgs/pull/295634#issuecomment-2444023294 shows matches well.
