From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Mon, 08 Apr 2024 08:14:37 +0000
Message-ID: <302269.rc1555405225@nixpkgs.nixlore.dev>
In-Reply-To: <302269.patch.597b156b0166@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev> <302269.patch.597b156b0166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#discussion_r1555405225
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thc-secure-delete/package.nix b/pkgs/by-name/th/thc-secure-delete/package.nix
> @@ -4,35 +4,39 @@
> [...]
>      runHook postInstall
>    '';
>  
>    meta = with lib; {
>      description = "THC's Secure Delete tools";
>      homepage = "https://github.com/gordrs/thc-secure-delete";
> -    changelog = "https://github.com/gordrs/thc-secure-delete/blob/finalAttrs.rev/CHANGES";
> +    changelog = "https://github.com/gordrs/thc-secure-delete/blob/finalAttrs.version/CHANGES";

```suggestion
    changelog = "https://github.com/gordrs/thc-secure-delete/blob/${finalAttrs.version}/CHANGES";
```
