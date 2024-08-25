From: "hut" <hut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outfly: init at v0.14.0
Date: Sun, 25 Aug 2024 23:25:24 +0000
Message-ID: <337116.rc1730452590@nixpkgs.nixlore.dev>
In-Reply-To: <337116.rc1730256103@nixpkgs.nixlore.dev>
References: <337116@nixpkgs.nixlore.dev> <337116.rc1730256103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337116#discussion_r1730452590
X-GitHub-Login: hut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    })
> +  ];
> +  meta = {
> +    description = "A breathtaking 3D space game in the rings of Jupiter";
> +    homepage = "https://yunicode.itch.io/outgly";
> +    downloadPage = "https://codeberg.org/outfly/outfly/releases";
> +    changelog = "https://codeberg.org/outfly/outfly/releases/tag/v${version}";
> +    license = lib.licenses.gpl3;

Assets are not just under CC-BY-4.0, but also:

- CC-BY-3.0
- CC-BY-SA-3.0
- [Pixabay Content License](https://pixabay.com/service/license-summary)
- SIL OPEN FONT LICENSE Version 1.1
- CC0 and public domain (not sure if this is relevant)
- [A custom license](https://bjj.mmedia.is/acknow.html), stating "[the assets] are publicly available. You do not need a special permission to use them"

more info: https://codeberg.org/outfly/outfly/src/branch/main/LICENSE.md
