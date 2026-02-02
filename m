From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 02 Feb 2026 00:38:03 +0000
Message-ID: <376299.c3832385134@nixpkgs.nixlore.dev>
In-Reply-To: <376299@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#issuecomment-3832385134
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick note: since renaming the install step into the build step. I forgot to also rename `postinstall` to `postbuild` for opencode. That's probably why it's failing. 

I suspect that one of those scripts actually does the symlink/path normalisation and the other handles other inconsistencies.

Since we already handle one, we should probably remove that script (this is just an educated guess)
