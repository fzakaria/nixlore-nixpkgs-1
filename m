From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bato: init at 0.1.7
Date: Fri, 16 Aug 2024 22:15:08 +0000
Message-ID: <335246.rc1720398878@nixpkgs.nixlore.dev>
In-Reply-To: <335246.patch.c39e28cef834@nixpkgs.nixlore.dev>
References: <335246@nixpkgs.nixlore.dev> <335246.patch.c39e28cef834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335246#discussion_r1720398878
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bato/package.nix b/pkgs/by-name/ba/bato/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  cargoHash = "sha256-cqrSyZjfBSfF015nwOcRy2rkE4XzFPxJCQZGrqZXLEA=";
> +
> +  nativeBuildInputs = with pkgs; [
> +    pkg-config
> +    cmake
> +  ];
> +
> +  buildInputs = with pkgs; [ libnotify ];

```suggestion
  buildInputs = [ libnotify ];
```
