From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Fri, 09 Feb 2024 17:57:00 +0000
Message-ID: <285177.rc1484641223@nixpkgs.nixlore.dev>
In-Reply-To: <285177.patch.1816172445bb@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev> <285177.patch.1816172445bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#discussion_r1484641223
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

I'm fine with this new `plugins` attribute, but maybe it is an overkill? I'm not aware of anything "native plugin" other than GMIC. It might be simpler if we always build krita with GMIC plugin
