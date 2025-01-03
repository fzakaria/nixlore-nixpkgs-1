From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmsquic: init at 2.4.7
Date: Fri, 03 Jan 2025 00:09:40 +0000
Message-ID: <370390.rc1901384911@nixpkgs.nixlore.dev>
In-Reply-To: <370390.patch.55ec1eee1ec6@nixpkgs.nixlore.dev>
References: <370390@nixpkgs.nixlore.dev> <370390.patch.55ec1eee1ec6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370390#discussion_r1901384911
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmsquic/package.nix b/pkgs/by-name/li/libmsquic/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake perl coreutils ];
> +
> +  buildInputs = [ lttng-tools libatomic_ops ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"

This is handled automatically, not needed.
