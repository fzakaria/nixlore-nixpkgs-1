From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libclipboard: init at 1.1
Date: Fri, 17 May 2024 16:50:19 +0000
Message-ID: <311224.rc1605313593@nixpkgs.nixlore.dev>
In-Reply-To: <311224.patch.f1b079c3e0d3@nixpkgs.nixlore.dev>
References: <311224@nixpkgs.nixlore.dev> <311224.patch.f1b079c3e0d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311224#discussion_r1605313593
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libclipboard/package.nix b/pkgs/by-name/li/libclipboard/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [ libxcb libXau libXdmcp ];
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
> +  outputs = [ "out" "dev" ];
> +
> +  meta = {
> +    description = "Lightweight cross-platform clipboard library";

still `homepage`
