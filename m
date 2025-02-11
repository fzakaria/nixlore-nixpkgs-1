From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yew-fmt: init at 0.5.3
Date: Tue, 11 Feb 2025 02:01:00 +0000
Message-ID: <380912.rc1950138221@nixpkgs.nixlore.dev>
In-Reply-To: <380912.patch.ae7d0f89fa47@nixpkgs.nixlore.dev>
References: <380912@nixpkgs.nixlore.dev> <380912.patch.ae7d0f89fa47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380912#discussion_r1950138221
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yew-fmt/package.nix b/pkgs/by-name/ye/yew-fmt/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-Ck6WA6ROm8APTsgoxbVGUqoblc5awW+hmmzcy4ZFoBM=";
> +  };
> +
> +  cargoHash = "sha256-Fp8MT1LJ1EpqwEZ+SpOomqZ7we47w2S5ExkB966Z3r0=";
> +  # We skip the tests as they run with `rustfmt`, but they could be added if needed.
> +  doCheck = false;
> +  useFetchCargoVendor = true;
> +

could you please add passthru.updateScript as well?
