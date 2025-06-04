From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: make db_path option writeable
Date: Wed, 04 Jun 2025 00:19:03 +0000
Message-ID: <407768.c2937827818@nixpkgs.nixlore.dev>
In-Reply-To: <407768@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768#issuecomment-2937827818
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you considered a bind mount to swap out the backing store below /var/lib/kanidm? If so, why doesn't that work for you?

Leaving the module as-is simplifies maintenance, because fewer considerations need to be made about the management of the `StateDirectory=`.
