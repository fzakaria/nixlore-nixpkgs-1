From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: use NIX_SSL_CERT_FILE as a fallback
Date: Tue, 20 Aug 2024 15:27:52 +0000
Message-ID: <335294.r2248345417@nixpkgs.nixlore.dev>
In-Reply-To: <335294@nixpkgs.nixlore.dev>
References: <335294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335294#pullrequestreview-2248345417
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

OK, I think this all works. I don't have a usecase to test it, but I did see that setting it to an invalid value did cause the derivation to error.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
