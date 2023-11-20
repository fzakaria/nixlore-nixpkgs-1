From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vesktop-pnpm-deps
Date: Mon, 20 Nov 2023 16:53:30 +0000
Message-ID: <268517.c1819451498@nixpkgs.nixlore.dev>
In-Reply-To: <268517@nixpkgs.nixlore.dev>
References: <268517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268517#issuecomment-1819451498
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR at https://github.com/NixOS/nixpkgs/pull/268758 fixing this.

It includes cacert in the build, which in-turn adds `NIX_SSL_CERT_FILE=@out@/etc/ssl/certs/ca-bundle.crt` to the environment
