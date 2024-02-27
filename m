From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftop: init at 0.2.1
Date: Tue, 27 Feb 2024 08:48:10 +0000
Message-ID: <291722.rc1503855947@nixpkgs.nixlore.dev>
In-Reply-To: <291722.patch.4060be5bf0ff@nixpkgs.nixlore.dev>
References: <291722@nixpkgs.nixlore.dev> <291722.patch.4060be5bf0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291722#discussion_r1503855947
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpftop/package.nix b/pkgs/by-name/bp/bpftop/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-+zh7GZ/fbhxLNQkkHFZqtJxy2IeS+KX5s2Qi5N21u/0=";
> +
> +  buildInputs = [ elfutils zlib libbpf ];
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];

```suggestion
  buildInputs = [
    elfutils
    libbpf
    zlib
  ];
  
  nativeBuildInputs = [
    pkg-config
  ];
```
