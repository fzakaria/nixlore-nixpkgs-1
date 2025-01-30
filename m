From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snarkvm: init at 1.2.1
Date: Thu, 30 Jan 2025 21:47:15 +0000
Message-ID: <378103.rc1936339078@nixpkgs.nixlore.dev>
In-Reply-To: <378103.rc1936199505@nixpkgs.nixlore.dev>
References: <378103@nixpkgs.nixlore.dev> <378103.rc1936199505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378103#discussion_r1936339078
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/snarkvm/default.nix b/pkgs/applications/blockchains/snarkvm/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      --skip=package::run::tests::test_run_with_import \
> +      --skip=package::build::tests::test_build_with_import
> +  '';
> +
> +  meta = with lib; {
> +    description = "zero-knowledge virtual machine (zk-VM)";
> +    homepage = "https://github.com/ProvableHQ/snarkVM";
> +    maintainers = [ ];

Add a new entry to [`maintainers/maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix). Make sure to read the comment at the start of the file!
