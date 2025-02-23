From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.psalm: 6.5.0 -> 6.8.6
Date: Sun, 23 Feb 2025 20:00:16 +0000
Message-ID: <384574.c2677086815@nixpkgs.nixlore.dev>
In-Reply-To: <384574@nixpkgs.nixlore.dev>
References: <384574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384574#issuecomment-2677086815
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the confirmation from @danog (https://github.com/vimeo/psalm/commit/15731eaf13f65b4566d5795030bcc7c85f81dde4#r152900744) that building the PHAR with PHP 8.1 is not working due to a bug in Humbug/Box.

Marking it as broken for PHP 8.1 is definitely the way to go then, I don't really want to maintain a custom `composer.lock` just for PHP 8.1.
