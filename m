From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Thu, 10 Apr 2025 12:08:20 +0000
Message-ID: <397658.rc2037195492@nixpkgs.nixlore.dev>
In-Reply-To: <397658.r2756438891@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.r2756438891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2037195492
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rpclib/default.nix b/pkgs/development/libraries/rpclib/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    description = "RPC library for C++, providing both a client and server implementation";
> +    homepage = "https://github.com/rpclib/rpclib/";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ balodja ];
> +  };

Could you avoid please `with lib;`? See https://github.com/nix-community/nix-init/pull/292 and links within .
