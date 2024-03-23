From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opcua-commander: init at 0.37.0
Date: Sat, 23 Mar 2024 09:10:00 +0000
Message-ID: <298088.rc1536600720@nixpkgs.nixlore.dev>
In-Reply-To: <298088.rc1536247668@nixpkgs.nixlore.dev>
References: <298088@nixpkgs.nixlore.dev> <298088.rc1536247668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298088#discussion_r1536600720
X-GitHub-Login: jonboh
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

not really sure how these two got the incorrect values... I must have ended up pushing one of the previous versions, sorry for that, it should be fixed now.
