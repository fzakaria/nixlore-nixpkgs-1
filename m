From: "SyntaxualSugar" <SyntaxualSugar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stl-thumb: init at 0.5.0
Date: Sun, 05 Jan 2025 20:46:33 +0000
Message-ID: <370942.rc1903337138@nixpkgs.nixlore.dev>
In-Reply-To: <370942.rc1903157823@nixpkgs.nixlore.dev>
References: <370942@nixpkgs.nixlore.dev> <370942.rc1903157823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370942#discussion_r1903337138
X-GitHub-Login: SyntaxualSugar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stl-thumb/package.nix b/pkgs/by-name/st/stl-thumb/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    platforms = platforms.linux;
> +    maintainers = with lib.maintainers; [ SyntaxualSugar ];
> +  };
> +  buildInputs = with pkgs; [
> +    fontconfig
> +    libX11
> +  ];
> +  propagatedBuildInputs = [

I believe I was propagating them while trying to get the tests to work. For my education, what is the downside of propagating inputs?
