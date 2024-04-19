From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fork-cleaner: init at 2.3.1
Date: Fri, 19 Apr 2024 09:12:45 +0000
Message-ID: <303817.rc1572077471@nixpkgs.nixlore.dev>
In-Reply-To: <303817.patch.1b8431ab0d2b@nixpkgs.nixlore.dev>
References: <303817@nixpkgs.nixlore.dev> <303817.patch.1b8431ab0d2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303817#discussion_r1572077471
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fork-cleaner/package.nix b/pkgs/by-name/fo/fork-cleaner/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      repo = "fork-cleaner";
> +      rev = "v${version}";
> +      sha256 = "sha256-JNmpcDwmxR+s4regOWz8FAJllBNRfOCmVwkDs7tlChA=";
> +    };
> +
> +    vendorHash = "sha256-QuIaXXkch5PCpX8P755X8j7MeNnbewWo7NB+Vue1/Pk=";
> +
> +    allowGoReference = true;

Please add a comment to explain why.
