From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phpfpm module does not respect config.services.phpfpm.pools.<name>.user
Date: Sun, 19 May 2024 20:18:53 +0000
Message-ID: <312974.c2119348690@nixpkgs.nixlore.dev>
In-Reply-To: <312974@nixpkgs.nixlore.dev>
References: <312974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312974#issuecomment-2119348690
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is by design

`php-fpm` runs the master process as `root` and then spawns child processes as the specified `user` and `group` values
