From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apple-fonts: init at 1.0.3
Date: Sun, 07 Jan 2024 15:36:06 +0000
Message-ID: <279387.rc1444026883@nixpkgs.nixlore.dev>
In-Reply-To: <279387@nixpkgs.nixlore.dev>
References: <279387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279387#discussion_r1444026883
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/apple-fonts/default.nix b/pkgs/data/fonts/apple-fonts/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    rm -rf $out/fontfiles
> +  '';
> +
> +  meta = with lib; {
> +    description = "Apple San Francisco, New York fonts";
> +    homepage = "https://developer.apple.com/fonts/";
> +    license = lib.licenses.unfree;
> +    #maintainers = with maintainers; [ TheDuckWithAMonocle ];

Please add yourself as a maintainer in a separate commit before adding the package.
