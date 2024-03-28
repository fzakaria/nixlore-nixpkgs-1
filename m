From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinymist: init at 0.11.1
Date: Thu, 28 Mar 2024 08:32:27 +0000
Message-ID: <298972.rc1542510175@nixpkgs.nixlore.dev>
In-Reply-To: <298972.rc1542205833@nixpkgs.nixlore.dev>
References: <298972@nixpkgs.nixlore.dev> <298972.rc1542205833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298972#discussion_r1542510175
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinymist/package.nix b/pkgs/by-name/ti/tinymist/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  buildInputs = [
> +    libgit2
> +    openssl
> +    zlib
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk_11_0.frameworks.CoreFoundation
> +    darwin.apple_sdk_11_0.frameworks.CoreServices
> +    darwin.apple_sdk_11_0.frameworks.Security

Thanks for all the suggestions! Hope all works now
