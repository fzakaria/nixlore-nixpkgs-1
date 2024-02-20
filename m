From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] build-support/php: set `COMPOSER_ROOT_VERSION` environment variable
Date: Tue, 20 Feb 2024 07:18:33 +0000
Message-ID: <285828.c1953612379@nixpkgs.nixlore.dev>
In-Reply-To: <285828@nixpkgs.nixlore.dev>
References: <285828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285828#issuecomment-1953612379
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build phpPackages.psalm phpPackages.php-parallel-lint phpPackages.php-codesniffer phpPackages.phpcs phpPackages.phpcbf
