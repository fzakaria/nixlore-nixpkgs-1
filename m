From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mieru: init at 3.7.0
Date: Tue, 29 Oct 2024 11:46:00 +0000
Message-ID: <295634.rc1820642512@nixpkgs.nixlore.dev>
In-Reply-To: <295634.patch.1ca1f67dd28c@nixpkgs.nixlore.dev>
References: <295634@nixpkgs.nixlore.dev> <295634.patch.1ca1f67dd28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295634#discussion_r1820642512
X-GitHub-Login: Aleksanaa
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

hash mismatch
