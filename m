From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vesktop-pnpm-deps
Date: Mon, 20 Nov 2023 07:57:55 +0000
Message-ID: <268517.c1818406704@nixpkgs.nixlore.dev>
In-Reply-To: <268517@nixpkgs.nixlore.dev>
References: <268517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268517#issuecomment-1818406704
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Scrumplex Can these changes be reverted until at least hydra builds properly?

I just reverted https://github.com/NixOS/nixpkgs/pull/265659 in my local checkout of master and ran `nix build -vL .#vesktop.pnpm-deps --rebuild --keep-failed` which resulted in the same `UNABLE_TO_GET_ISSUER_CERT_LOCALLY` errors. So this has nothing to do with the PR above
