From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: move phpPackage default into option
Date: Wed, 09 Jul 2025 15:44:03 +0000
Message-ID: <423792.r3002073609@nixpkgs.nixlore.dev>
In-Reply-To: <423792@nixpkgs.nixlore.dev>
References: <423792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423792#pullrequestreview-3002073609
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it make more sense to use `config.services.phpfpm.pools.nextcloud.phpPackage`?

That way, you'd actually get the correct package, i.e. the env that also contains extensions and additional php.ini settings.
