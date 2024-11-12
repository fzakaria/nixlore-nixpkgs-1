From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: init at 2.2.6
Date: Tue, 12 Nov 2024 15:38:06 +0000
Message-ID: <353814.c2470865422@nixpkgs.nixlore.dev>
In-Reply-To: <353814@nixpkgs.nixlore.dev>
References: <353814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353814#issuecomment-2470865422
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i seem to also get a run-time error tho about the db, for which it similarly defaults to trying to write to the nix store:

You need to change the database path in `settings.json`. I am going to update my instructions with this precision, thanks!
