From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Mon, 26 Feb 2024 12:58:43 +0000
Message-ID: <264621.rc1502574599@nixpkgs.nixlore.dev>
In-Reply-To: <264621@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#discussion_r1502574599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneVPL-intel-gpu/package.nix b/pkgs/by-name/on/oneVPL-intel-gpu/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  buildInputs = [ libdrm libva ];
> +
> +  meta = {
> +    description = "oneAPI Video Processing Library Intel GPU implementation";
> +    homepage = "https://github.com/oneapi-src/oneVPL-intel-gpu";
> +    changelog = "";

```suggestion
    changelog = "https://github.com/oneapi-src/oneVPL-intel-gpu/releases/tag/${srv.rev}";
```
