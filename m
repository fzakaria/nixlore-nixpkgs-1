From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.htmllistparse: init at 0.6.1
Date: Wed, 08 Nov 2023 15:08:42 +0000
Message-ID: <266267.rc1386774783@nixpkgs.nixlore.dev>
In-Reply-To: <266267.rc1386766789@nixpkgs.nixlore.dev>
References: <266267@nixpkgs.nixlore.dev> <266267.rc1386766789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266267#discussion_r1386774783
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/htmllistparse/default.nix b/pkgs/development/python-modules/htmllistparse/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  propagatedBuildInputs = [ beautifulsoup4 html5lib requests fusepy ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/gumblex/htmllisting-parser";
> +    description = "Python parser for Apache/nginx-style HTML directory listing";
> +    license = [ licenses.mit ] ;
> +    maintainers = with maintainers; [ hexchen ];

The package does not have an executable. It is a python library.
