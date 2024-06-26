From: "dyercode" <dyercode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsMusl.ponyc
Date: Wed, 26 Jun 2024 18:41:55 +0000
Message-ID: <281592.c2192405104@nixpkgs.nixlore.dev>
In-Reply-To: <281592@nixpkgs.nixlore.dev>
References: <281592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281592#issuecomment-2192405104
X-GitHub-Login: dyercode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error is occurring for me when using as a flake, not just musl. Bumping ponyc to current (0.58.5) fixes for me. I have a PR ready to go if you'd be open to it.

I did smoketest the musl build, it ends up failing with a different error (sorry lost the stdout and build takes hours for me).
