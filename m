From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycelium: init at 0.4.2
Date: Tue, 27 Feb 2024 12:59:12 +0000
Message-ID: <288956.rc1504189244@nixpkgs.nixlore.dev>
In-Reply-To: <288956.patch.bd5bc4bcb6c6@nixpkgs.nixlore.dev>
References: <288956@nixpkgs.nixlore.dev> <288956.patch.bd5bc4bcb6c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288956#discussion_r1504189244
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mycelium/package.nix b/pkgs/by-name/my/mycelium/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "";
> +    homepage = "https://github.com/threefoldtech/mycelium";
> +    changelog = "https://github.com/threefoldtech/mycelium/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ matthewcroughan ];
> +    mainProgram = "mycelium";

What platforms did you try with? At least an impure `cargo build` on aarch64 did not work for me, see https://github.com/threefoldtech/mycelium/issues/132.
