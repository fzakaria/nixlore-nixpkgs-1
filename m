From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/formats: add generator for PHP config files
Date: Tue, 14 May 2024 07:25:59 +0000
Message-ID: <311299.c2109471702@nixpkgs.nixlore.dev>
In-Reply-To: <311299@nixpkgs.nixlore.dev>
References: <311299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311299#issuecomment-2109471702
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drupol: I quickly reviewed and left a comment.
> 
> I'm wondering if we could validate the config with `php -l` by default and eventually format it using PSR-12  with PHP-CS-Fixer.

I'm afraid that it will slow down evaluation a lot.
