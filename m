From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: 2nd fix for pyopenssl
Date: Tue, 03 Jun 2025 11:16:28 +0000
Message-ID: <413332.rc2123500655@nixpkgs.nixlore.dev>
In-Reply-To: <413332.rc2123396899@nixpkgs.nixlore.dev>
References: <413332@nixpkgs.nixlore.dev> <413332.rc2123396899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413332#discussion_r2123500655
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -25,12 +25,15 @@ let
> [...]
>        pyopenssl = super.pyopenssl.overridePythonAttrs (old: rec {
>          version = "24.2.1";
>          src = old.src.override {
>            tag = version;
> -          hash = "sha256-otK7Y7Kb/l3QOErhAcuDHB/CKG9l1vH2BTnOieAWNc0=";
> +          hash = "sha256-/TQnDWdycN4hQ7ZGvBhMJEZVafmL+0wy9eJ8hC6rfio=";
>          };
> +        doCheck = false;

done
