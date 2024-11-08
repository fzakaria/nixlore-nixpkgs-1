From: "jorikvanveen" <jorikvanveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Fri, 08 Nov 2024 16:34:40 +0000
Message-ID: <353386.rc1834700527@nixpkgs.nixlore.dev>
In-Reply-To: <353386.rc1829559384@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev> <353386.rc1829559384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#discussion_r1834700527
X-GitHub-Login: jorikvanveen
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

Which imports should be checked? Do I just put all of them?
