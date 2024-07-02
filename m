From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pass: add tail extension
Date: Tue, 02 Jul 2024 06:41:33 +0000
Message-ID: <322735.rc1661920521@nixpkgs.nixlore.dev>
In-Reply-To: <322735.r2152830392@nixpkgs.nixlore.dev>
References: <322735@nixpkgs.nixlore.dev> <322735.r2152830392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322735#discussion_r1661920521
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/tail.nix b/pkgs/tools/security/pass/extensions/tail.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "palortoff";
> +    repo = "pass-extension-tail";
> +    rev = "v${version}";
> +    sha256 = "RyPXW4Lgx6GdF9j+zEJqKRGxinDwPCmF9WXJ5yW4Pcc=";
> +  };
> +
> +  buildInputs = [ ];

Remove it
