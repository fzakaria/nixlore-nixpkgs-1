From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyme: init at 1.5.0
Date: Tue, 24 Oct 2023 03:09:14 +0000
Message-ID: <263017.rc1369499711@nixpkgs.nixlore.dev>
In-Reply-To: <263017.patch.a3ba0010c0b2@nixpkgs.nixlore.dev>
References: <263017@nixpkgs.nixlore.dev> <263017.patch.a3ba0010c0b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263017#discussion_r1369499711
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyme/package.nix b/pkgs/by-name/cy/cyme/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tuna-f1sh/cyme";
> +    description = "A modern cross-platform lsusb";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ h7x4 ];
> +    platforms = platforms.unix;

```suggestion
```

`rustPlatform.buildRustPackage` already set a default `meta.platform`.
