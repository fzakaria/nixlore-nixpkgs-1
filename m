From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packetry: init at 0.2.2
Date: Sun, 20 Oct 2024 08:54:18 +0000
Message-ID: <349828.rc1807733407@nixpkgs.nixlore.dev>
In-Reply-To: <349828.patch.d84e55cac420@nixpkgs.nixlore.dev>
References: <349828@nixpkgs.nixlore.dev> <349828.patch.d84e55cac420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349828#discussion_r1807733407
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.AppKit
> +    ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "USB 2.0 protocol analysis application for use with Cynthion.";

```suggestion
    description = "USB 2.0 protocol analysis application for use with Cynthion";
```
