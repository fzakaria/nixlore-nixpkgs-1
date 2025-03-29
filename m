From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krakatau2: init at 0-unstable-2025-02-01
Date: Sat, 29 Mar 2025 18:38:52 +0000
Message-ID: <394168.rc2019927277@nixpkgs.nixlore.dev>
In-Reply-To: <394168.patch.0b2d6d8ad208@nixpkgs.nixlore.dev>
References: <394168@nixpkgs.nixlore.dev> <394168.patch.0b2d6d8ad208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394168#discussion_r2019927277
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krakatau2/package.nix b/pkgs/by-name/kr/krakatau2/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  meta = {
> +    description = "Java decompiler, assembler, and disassembler";

```suggestion
    description = "Java decompiler, assembler, and disassembler";
    homepage = "https://github.com/Storyyeller/Krakatau";
```
