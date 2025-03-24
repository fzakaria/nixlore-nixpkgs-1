From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] pixelfed: 0.12.3 -> 0.12.4
Date: Mon, 24 Mar 2025 16:18:55 +0000
Message-ID: <392756.c2748694034@nixpkgs.nixlore.dev>
In-Reply-To: <392756@nixpkgs.nixlore.dev>
References: <392756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392756#issuecomment-2748694034
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 Verifying lock file contents can be installed on current platform.
 Your lock file does not contain a compatible set of packages. Please run composer update.

   Problem 1
     - laravel-notification-channels/expo is locked to version v2.0.0 and an update of this package was not requested.
     - laravel-notification-channels/expo v2.0.0 requires php ~8.3 -> your php version (8.2.28) does not satisfy that requirement.
