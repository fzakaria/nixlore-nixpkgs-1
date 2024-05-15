From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Wed, 15 May 2024 07:08:46 +0000
Message-ID: <311299.c2111746279@nixpkgs.nixlore.dev>
In-Reply-To: <311299@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#issuecomment-2111746279
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm wondering if we could validate the config with `php -l` by default and eventually format it using PSR-12  with PHP-CS-Fixer.
> 
> I'm afraid that it will slow down evaluation a lot.

It would be done at build time so there should be negligible effect on evaluation time.
