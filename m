From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpfman: init at 0.5.4
Date: Fri, 03 Jan 2025 13:08:47 +0000
Message-ID: <369098.rc1901771066@nixpkgs.nixlore.dev>
In-Reply-To: <369098.patch.6c4e9bfc45cb@nixpkgs.nixlore.dev>
References: <369098@nixpkgs.nixlore.dev> <369098.patch.6c4e9bfc45cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369098#discussion_r1901771066
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpfman/package.nix b/pkgs/by-name/bp/bpfman/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    "--skip=oci_utils::image_manager::tests::image_pull_and_bytecode_verify"
> +    "--skip=oci_utils::image_manager::tests::image_pull_and_bytecode_verify_legacy"
> +    "--skip=oci_utils::image_manager::tests::image_pull_failure"
> +    "--skip=oci_utils::image_manager::tests::image_pull_policy_never_failure"
> +    "--skip=oci_utils::image_manager::tests::private_image_pull_and_bytecode_verify"
> +  ];
> +
> +  meta = with lib; {

Do it without the with lib
