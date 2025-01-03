From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmsquic: init at 2.4.7
Date: Fri, 03 Jan 2025 00:09:58 +0000
Message-ID: <370390.rc1901385050@nixpkgs.nixlore.dev>
In-Reply-To: <370390.patch.55ec1eee1ec6@nixpkgs.nixlore.dev>
References: <370390@nixpkgs.nixlore.dev> <370390.patch.55ec1eee1ec6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370390#discussion_r1901385050
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmsquic/package.nix b/pkgs/by-name/li/libmsquic/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Cross-platform, C implementation of the IETF QUIC protocol, exposed to C, C++, C# and Rust. ";
> +    homepage = https://github.com/microsoft/msquic;
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with lib.maintainers; [ SohamG ];
> +  };

Please don't use `with lib;`.
