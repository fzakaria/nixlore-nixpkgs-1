From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-sh: init at 2.4.0
Date: Mon, 23 Sep 2024 03:44:38 +0000
Message-ID: <339289.rc1770745263@nixpkgs.nixlore.dev>
In-Reply-To: <339289.patch.c6fce22c09b1@nixpkgs.nixlore.dev>
References: <339289@nixpkgs.nixlore.dev> <339289.patch.c6fce22c09b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339289#discussion_r1770745263
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swift-sh/package.nix b/pkgs/by-name/sw/swift-sh/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    binPath="$(swiftpmBinPath)"
> +    mkdir -p $out/bin
> +    cp $binPath/swift-sh $out/bin/
> +  '';
> +
> +  meta = {
> +    description = "Easily script with third-party Swift dependencies.";
> +    homepage = "https://github.com/mxcl/swift-sh";

changelog missing.
