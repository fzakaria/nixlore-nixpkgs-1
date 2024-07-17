From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] any-nix-shell: 1.2.1 -> 2.0.0
Date: Wed, 17 Jul 2024 10:26:17 +0000
Message-ID: <327866.rc1680814034@nixpkgs.nixlore.dev>
In-Reply-To: <327866.rc1680795946@nixpkgs.nixlore.dev>
References: <327866@nixpkgs.nixlore.dev> <327866.rc1680795946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327866#discussion_r1680814034
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/any-nix-shell/package.nix b/pkgs/by-name/an/any-nix-shell/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    }
> +  '';
> +
> +  meta = with lib; {
> +    description = "fish, xonsh and zsh support for nix-shell";
> +    license = licenses.mit;
> +    homepage = "https://github.com/haslersn/any-nix-shell";
> +    maintainers = with maintainers; [ haslersn ];

Yes, I'm active
