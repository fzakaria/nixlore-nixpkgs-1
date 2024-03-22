From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opcua-commander: init at 0.37.0
Date: Fri, 22 Mar 2024 21:37:15 +0000
Message-ID: <298088.rc1536247668@nixpkgs.nixlore.dev>
In-Reply-To: <298088.patch.4eea91bac0d4@nixpkgs.nixlore.dev>
References: <298088@nixpkgs.nixlore.dev> <298088.patch.4eea91bac0d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298088#discussion_r1536247668
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opcua-commander/package.nix b/pkgs/by-name/op/opcua-commander/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "node-opcua";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-WoRbZTgnkWqtHDgguQns7A4pOKLN+m6n4hZ+imv8nWg=";
> +  };
> +
> +  npmDepsHash = "sha256-4rZZESyRSDsmMoVVQJbQnePBn+hwXw0w1BKN2rcRTvs=";

```
error: hash mismatch in fixed-output derivation '/nix/store/jgi8br3zwqj3dnqdabrs9z4mws78ss2r-opcua-commander-0.37.0-npm-deps.drv':
         specified: sha256-4rZZESyRSDsmMoVVQJbQnePBn+hwXw0w1BKN2rcRTvs=
            got:    sha256-Ux1X/3sam9WHrTfqoWv1r9p3pJOs6BaeFsxHizAvjXA=
```
