From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Sat, 10 Feb 2024 00:10:01 +0000
Message-ID: <285177.rc1484904327@nixpkgs.nixlore.dev>
In-Reply-To: <285177.rc1484641223@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev> <285177.rc1484641223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#discussion_r1484904327
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/krita.section.md b/doc/packages/krita.section.md
> @@ -0,0 +1,27 @@
> +# Krita {#sec-krita}
> +
> +## Installing binary plugins {#krita-install-plugins}
> +
> +You can choose what plugins are added to Krita by overriding the
> +`plugins` attribute.

> It seems sane to preemptively add support for more if it's trivial to do

Probably no one has a plan to introduce new "native plugin", and I don't think this "native plugin" thing is not designed to be used to extend Krita (I might be wrong). Documenting how to add additional plugins while no additional plugin exists might confuse people.
