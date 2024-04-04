From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proto: init at 0.32.2
Date: Thu, 04 Apr 2024 15:20:29 +0000
Message-ID: <301492.rc1551892142@nixpkgs.nixlore.dev>
In-Reply-To: <301492.patch.b42ac8092316@nixpkgs.nixlore.dev>
References: <301492@nixpkgs.nixlore.dev> <301492.patch.b42ac8092316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301492#discussion_r1551892142
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proto/package.nix b/pkgs/by-name/pr/proto/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --set PROTO_LOOKUP_DIR $out/bin
> +  '';
> +
> +  meta = {
> +    description = "A pluggable multi-language version manager";
> +    longDescription = ''
> +      proto is a pluggable next-generation version manager for multiple programming languages. A unified toolchain.
> +      If you use language runtimes installed by proto, you need to set `''${PROTO_HOME:-$HOME/.proto}/bin` to `PATH` in your shell startup files.

I'm unsure if this shouldn't rather be a comment in the package. If this is mentioned somewhere in proto's own documentation, we should drop it here. If not, and if it's not NixOS-specific, I'm fine with having it.
