From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 28 Jul 2024 22:07:46 +0000
Message-ID: <330708.rc1694345731@nixpkgs.nixlore.dev>
In-Reply-To: <330708.patch.afb0b0ee5821@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.patch.afb0b0ee5821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1694345731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/collabora-online.nix b/nixos/modules/services/web-apps/collabora-online.nix
> @@ -0,0 +1,1638 @@
> [...]
> +          "fr_FR"
> +          "it"
> +          "nl"
> +          "pt_BR"
> +          "pt_PT"
> +          "ru"
> +        ];
> +        description = ''List of supported languages of Writing Aids (spell checker, grammar checker, thesaurus, hyphenation) on this instance. Allowing too many has negative effect on startup performance.'';

```suggestion
        description = ''
          List of supported languages of Writing Aids (spell checker, grammar checker, thesaurus, hyphenation) on this instance.
          Allowing too many has negative effect on startup performance.
        '';
```
