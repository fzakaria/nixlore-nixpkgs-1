From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Tue, 16 Apr 2024 23:44:19 +0000
Message-ID: <302269.rc1568044731@nixpkgs.nixlore.dev>
In-Reply-To: <302269.patch.597b156b0166@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.patch.597b156b0166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1568044731
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thc-secure-delete/package.nix b/pkgs/by-name/th/thc-secure-delete/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    install -Dm755 sswap.1 $out/share/man/man1/sswap.1.gz
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "THC's Secure Delete tools";
> +    homepage = "https://github.com/gordrs/thc-secure-delete";
> +    changelog = "https://github.com/gordrs/thc-secure-delete/blob/${finalAttrs.version}/CHANGES";

```suggestion
    changelog = "https://github.com/gordrs/thc-secure-delete/blob/v${finalAttrs.version}/CHANGES";
```
