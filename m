From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] build-support/php: update `composer validate` steps
Date: Wed, 06 Mar 2024 10:11:53 +0000
Message-ID: <293712.c1980519795@nixpkgs.nixlore.dev>
In-Reply-To: <293712@nixpkgs.nixlore.dev>
References: <293712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293712#issuecomment-1980519795
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build phpPackages.composer phpunit snipe-it phpPackages.psalm phpPackages.phpstan
