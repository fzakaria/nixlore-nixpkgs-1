From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Wed, 26 Jun 2024 10:20:21 +0000
Message-ID: <316431.rc1654542542@nixpkgs.nixlore.dev>
In-Reply-To: <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev> <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#discussion_r1654542542
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerjython/package.nix b/pkgs/by-name/ti/tigerjython/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    install -Dm444 ${icon} $out/share/icons/hicolor/64x64/apps/tigerjython.png
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.tigerjython.com";

```suggestion
    homepage = "https://www.tigerjython.ch";
```

Might be better to always use the same TLD. `.com`, `.de` and `.ch` all seem to point to the same site.
