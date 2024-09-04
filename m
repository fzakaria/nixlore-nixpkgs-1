From: "coadler" <coadler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wush: init at 0.1.2
Date: Wed, 04 Sep 2024 14:58:31 +0000
Message-ID: <338382.rc1743962313@nixpkgs.nixlore.dev>
In-Reply-To: <338382.patch.3643aa216202@nixpkgs.nixlore.dev>
References: <338382@nixpkgs.nixlore.dev> <338382.patch.3643aa216202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338382#discussion_r1743962313
X-GitHub-Login: coadler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wu/wush/package.nix b/pkgs/by-name/wu/wush/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-s -w -X main.version=${version}"
> +  ];
> +
> +  CGO_ENABLED = 0;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/coder/wush";
> +    description = "CLI P2P file transfer tool over wireguard";

```suggestion
    description = "Transfer files between computers via WireGuard";
```
To stay in line with the homebrew pkg https://github.com/Homebrew/homebrew-core/pull/183296/files#diff-abeabfe2c810a79c21facd1fe5fc7f0d6f805b11318540027fc2e55866f8e44aR2
