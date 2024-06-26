From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limesurvey: drop default encryption key and nonce
Date: Wed, 26 Jun 2024 22:18:34 +0000
Message-ID: <322585.c2192714292@nixpkgs.nixlore.dev>
In-Reply-To: <322585@nixpkgs.nixlore.dev>
References: <322585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322585#issuecomment-2192714292
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we use file_get_contents to make config.php look up the secrets from a path?
