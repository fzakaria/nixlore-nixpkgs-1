From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: `buildComposerProject2` does not work with Drupal projects
Date: Fri, 17 Jan 2025 16:34:40 +0000
Message-ID: <373626.c2598742724@nixpkgs.nixlore.dev>
In-Reply-To: <373626@nixpkgs.nixlore.dev>
References: <373626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373626#issuecomment-2598742724
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The solution to this is to actually respect the "extra" > "installer-paths" property in the composer.json file, you have to get all the keys inside that object and copy all those over to the result along with the vendor folder and not just the vendor folder.

I made a lot of energy in the PHP builder lately but I don't use PHP anymore. A little help would be very welcome to fix this. The Build wrapper for PHP is here: https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/php/builders/v2/hooks and everything happen in bash files.
