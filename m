From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tex-fmt: init at 0.1.0
Date: Mon, 29 Apr 2024 03:13:01 +0000
Message-ID: <307295.rc1582502950@nixpkgs.nixlore.dev>
In-Reply-To: <307295@nixpkgs.nixlore.dev>
References: <307295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307295#discussion_r1582502950
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tex-fmt/package.nix b/pkgs/by-name/te/tex-fmt/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  meta = {
> +    description = "A LaTeX formatter written in Rust";
> +    homepage = "https://github.com/WGUNDERWOOD/tex-fmt";
> +    license = lib.licenses.mit;
> +    mainProgram = "tex-fmt";
> +    maintainers = with lib.maintainers; [ wgunderwood ];
> +    platforms = lib.platforms.linux;

```suggestion
```

This is auto-set by `rustPlatform.buildRustPackage`; you should set this only when the upstream explicitly says something like  "Linux-only".
