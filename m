From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omekasy: init at 1.2.3
Date: Thu, 11 Jul 2024 12:41:11 +0000
Message-ID: <325744.rc1673945874@nixpkgs.nixlore.dev>
In-Reply-To: <325744.rc1673871490@nixpkgs.nixlore.dev>
References: <325744@nixpkgs.nixlore.dev> <325744.rc1673871490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325744#discussion_r1673945874
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omekasy/package.nix b/pkgs/by-name/om/omekasy/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-oPhO+gRWrwgABc+gGXnIC519F5XVvewUHo2y54RoE4U=";
> +  };
> +
> +  cargoSha256 = "sha256-6GjNn7FAcAihqNhPD18sUFe40ZQwXmFEQmoZNZL2trQ=";
> +
> +  meta = {
> +    description = "𝘾𝙤𝙢𝙢𝙖𝙣𝙙 𝙡𝙞𝙣𝙚 𝙖𝙥𝙥𝙡𝙞𝙘𝙖𝙩𝙞𝙤𝙣 𝕥𝕙𝕒𝕥 𝕔𝕠𝕟𝕧𝕖𝕣𝕥𝕤 𝕒𝕝𝕡𝕙𝕒𝕟𝕦𝕞𝕖𝕣𝕚𝕔 𝕔𝕙𝕒𝕣𝕒𝕔𝕥𝕖𝕣𝕤 𝒕𝒐 𝒗𝒂𝒓𝒊𝒐𝒖𝒔 𝒔𝒕𝒚𝒍𝒆𝒔 𝚍𝚎𝚏𝚒𝚗𝚎𝚍 𝚒𝚗 𝚄𝚗𝚒𝚌𝚘𝚍𝚎. ";

Mmh. I suppose it might break search? I'm not sure the "various styles" is quite descriptive enough, with this playful description it's obvious what the package does.

What do you think of providing a few examples in longDescription? It [wouldn't be the first](https://github.com/NixOS/nixpkgs/blob/9b1b4ecaf3bbebd6679cfceaa267d6b56e3f1e0e/pkgs/by-name/li/little_boxes/package.nix#L48-L50) to use weird characters there.

Anyway, fixed the `.  `. Ty. Wouldn't mind this getting merged as is.
