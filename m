From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Mon, 11 Nov 2024 10:57:37 +0000
Message-ID: <353386.rc1836490193@nixpkgs.nixlore.dev>
In-Reply-To: <353386.rc1829559384@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev> <353386.rc1829559384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#discussion_r1836490193
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-autocomplete/default.nix b/pkgs/development/python-modules/textual-autocomplete/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  pythonRelaxDeps = true;
> +
> +  dependencies = [
> +    textual
> +    typing-extensions
> +  ];
> +

It's okay now
