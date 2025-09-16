From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add extraSecrets option
Date: Tue, 16 Sep 2025 08:22:27 +0000
Message-ID: <394136.c3296531052@nixpkgs.nixlore.dev>
In-Reply-To: <394136@nixpkgs.nixlore.dev>
References: <394136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394136#issuecomment-3296531052
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not against this, however I'm not sure how the example you gave works. I also use `user_oidc`, but I don't see a way to configure the secret like you did (except for some custom PHP code in one of your config.php files :thinking:
Besides this example, how many secrets are actually stored in config.php? Usually they are supposed to be stored encrypted (with the instance secret) in the DB, so there shouldn't be many use-cases for this.
