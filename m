From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinymist: init at 0.11.1
Date: Thu, 28 Mar 2024 11:50:58 +0000
Message-ID: <298972.rc1542781668@nixpkgs.nixlore.dev>
In-Reply-To: <298972.rc1542105477@nixpkgs.nixlore.dev>
References: <298972@nixpkgs.nixlore.dev> <298972.rc1542105477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298972#discussion_r1542781668
X-GitHub-Login: drupol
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
> +    darwin.apple_sdk.frameworks.CoreFoundation
> +    darwin.apple_sdk.frameworks.CoreServices
> +    darwin.apple_sdk.frameworks.Security

It builds fine on the CI, is your comment still relevant?
