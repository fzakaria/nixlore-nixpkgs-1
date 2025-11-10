From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synochat: init at 1.2.3-0232
Date: Mon, 10 Nov 2025 22:19:30 +0000
Message-ID: <378881.rc2512160945@nixpkgs.nixlore.dev>
In-Reply-To: <378881.patch.8ceec95a5528@nixpkgs.nixlore.dev>
References: <378881@nixpkgs.nixlore.dev> <378881.patch.8ceec95a5528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378881#discussion_r2512160945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/synochat/package.nix b/pkgs/by-name/sy/synochat/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    url = "https://global.download.synology.com/download/Utility/ChatClient/${finalAttrs.version}/Ubuntu/x86_64/Synology%20Chat%20Client-${finalAttrs.version}.deb";
> +    # sha512 can be obtained from Arch AUR, converted using
> +    # $ nix hash convert --from base16 --hash-algo sha512 --to sri <hash>
> +    hash = "sha512-+UEX74s7spnZb7zm97gCrhjNQ2F2UC6hOGTHnMCGFpZxrGFUkB0/165X3hHd+hd9S/FIrpm70zlj4+xTF/Lk7w==";
> +  };
> +
> +  binary = "$out/opt/Synology\\ Chat/synochat";
> +

```suggestion
```
that's not a standard thing to do
