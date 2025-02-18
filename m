From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] age-plugin-tpm: 0.2.0 -> 0.3.0
Date: Tue, 18 Feb 2025 04:42:05 +0000
Message-ID: <382630.rc1959050063@nixpkgs.nixlore.dev>
In-Reply-To: <382630.patch.b9ae16305487@nixpkgs.nixlore.dev>
References: <382630@nixpkgs.nixlore.dev> <382630.patch.b9ae16305487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382630#discussion_r1959050063
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-tpm/tests/encrypt.nix b/pkgs/by-name/ag/age-plugin-tpm/tests/encrypt.nix
> @@ -0,0 +1,18 @@
> [...]
> +runCommand "age-plugin-tpm-encrypt"
> +  {
> +    nativeBuildInputs = [
> +      age
> +      age-plugin-tpm
> +    ];
> +    # example pubkey from Foxboron/age-plugin-tpm README
> +    AGE_RECIPIENT = "age1tpm1qg86fn5esp30u9h6jy6zvu9gcsvnac09vn8jzjxt8s3qtlcv5h2x287wm36";

```suggestion
    env.AGE_RECIPIENT = "age1tpm1qg86fn5esp30u9h6jy6zvu9gcsvnac09vn8jzjxt8s3qtlcv5h2x287wm36";
```
