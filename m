From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use fetchCargoVendor for wasm-bindgen-cli
Date: Tue, 28 Jan 2025 18:13:11 +0000
Message-ID: <377534.rc1932650259@nixpkgs.nixlore.dev>
In-Reply-To: <377534.patch.42ddad0e5841@nixpkgs.nixlore.dev>
References: <377534@nixpkgs.nixlore.dev> <377534.patch.42ddad0e5841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377534#discussion_r1932650259
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/webadmin.nix b/pkgs/by-name/st/stalwart-mail/webadmin.nix
> @@ -9,7 +9,8 @@
>    nodejs,
>    npmHooks,
>    llvmPackages,
> -  wasm-bindgen-cli,
> +  wasm-bindgen-cli_0_2_93,
> +  fetchCrate,

Unneeded change, likely a leftover.
