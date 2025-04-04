From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptographic-id-rs: init at 0.4.1
Date: Fri, 04 Apr 2025 19:40:39 +0000
Message-ID: <394849.rc2029346205@nixpkgs.nixlore.dev>
In-Reply-To: <394849.patch.f69cff9ccc0c@nixpkgs.nixlore.dev>
References: <394849@nixpkgs.nixlore.dev> <394849.patch.f69cff9ccc0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394849#discussion_r2029346205
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptographic-id-rs/package.nix b/pkgs/by-name/cr/cryptographic-id-rs/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  env = {
> +    LIBCLANG_PATH = "${lib.getLib libclang}/lib";
> +  };
> +
> +  meta = {
> +    description = "Attest the trustworthiness of a computer using asymmetric cryptography";
> +    homepage = "https://gitlab.com/cryptographic_id/cryptographic-id-rs";

```suggestion
    homepage = "https://gitlab.com/cryptographic_id/cryptographic-id-rs";
    changelog = "https://gitlab.com/cryptographic_id/cryptographic-id-rs/-/releases/v${finalAttrs.version}";
```
