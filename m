From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: update `composer validate` steps
Date: Tue, 05 Mar 2024 22:14:34 +0000
Message-ID: <293582.c1979727260@nixpkgs.nixlore.dev>
In-Reply-To: <293582@nixpkgs.nixlore.dev>
References: <293582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293582#issuecomment-1979727260
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build phpPackages.composer phpunit snipe-it phpPackages.psalm phpPackages.phpstan
