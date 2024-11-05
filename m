From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xeus-cling: fix improper linking with LLVM
Date: Tue, 05 Nov 2024 23:05:55 +0000
Message-ID: <351130.rc1830180190@nixpkgs.nixlore.dev>
In-Reply-To: <351130.patch.3f36a68d94a5@nixpkgs.nixlore.dev>
References: <351130@nixpkgs.nixlore.dev> <351130.patch.3f36a68d94a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351130#discussion_r1830180190
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix
> @@ -11,48 +14,81 @@
> [...]
> +      "${xeus-cling}/bin/xcpp"
> +      "-std=${std}"
> +      "-f" "{connection_file}"
> +    ];
> +    language = "cpp";
> +    logo32 = fetchurl {
> +      url = "https://upload.wikimedia.org/wikipedia/commons/thumb/1/18/ISO_C%2B%2B_Logo.svg/32px-ISO_C%2B%2B_Logo.svg.png";
> +      hash = "sha256-cr0TB8/j2mkcFhfCkz9F7ZANOuTlWA2OcWtDcXyOjHw=";

new hash should be "sha256-+TKtwXybKw4oAHfgOsDxvL4ucItPguF76HJHdFTd3s0=" (maybe file changed)
