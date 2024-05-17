From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] build-support/php: init new builder `php.buildComposerWithPlugin`, refactor `php.packages.composer`, etc
Date: Fri, 17 May 2024 08:36:24 +0000
Message-ID: <312231.c2117035979@nixpkgs.nixlore.dev>
In-Reply-To: <312231@nixpkgs.nixlore.dev>
References: <312231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312231#issuecomment-2117035979
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build php.packages.composer phpunit php.packages.composer-local-repo-plugin php.packages.cyclonedx-php-composer
