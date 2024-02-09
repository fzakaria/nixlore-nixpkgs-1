From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Fri, 09 Feb 2024 22:23:31 +0000
Message-ID: <285177.rc1484857869@nixpkgs.nixlore.dev>
In-Reply-To: <285177.rc1484641223@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev> <285177.rc1484641223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#discussion_r1484857869
X-GitHub-Login: lelgenio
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

In the past there where 0 external native plugins, now there is 1. 
It seems sane to preemptively add support for more if it's trivial to do, no?
