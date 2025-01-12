From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macskk: init at 1.4.1
Date: Sun, 12 Jan 2025 01:57:33 +0000
Message-ID: <355636.rc1912346787@nixpkgs.nixlore.dev>
In-Reply-To: <355636.patch.807dd189263c@nixpkgs.nixlore.dev>
References: <355636@nixpkgs.nixlore.dev> <355636.patch.807dd189263c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355636#discussion_r1912346787
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macskk/package.nix b/pkgs/by-name/ma/macskk/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Yet Another macOS SKK Input Method";
> +    homepage = "https://github.com/mtgto/macSKK";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
blocker:
The license is GPL-3.0-or-later.
For example, see https://github.com/mtgto/macSKK/blob/efc79b282086c50067e240e9147ce05d8525dc7f/macSKK/Action.swift#L1-L2
