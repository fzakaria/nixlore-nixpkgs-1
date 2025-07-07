From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Mon, 07 Jul 2025 11:46:10 +0000
Message-ID: <411958.c3044670333@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3044670333
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me like an issue with the dependency/script. I don't think it's a good practice for dependencies to have hard-fail checks on postgres version: they are *dependencies*. Like, adding support for new versions should not require updating all dependencies at once. I believe this should be a gradual and incremental integration. But I'm also relatively new to nixpkgs (newbie).

I can make a PR re-branding these hard errors to soft warnings if that's what we want.
