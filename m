From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusuma: 3.5.0 -> 3.7.0
Date: Sun, 09 Feb 2025 13:36:13 +0000
Message-ID: <376477.c2646306921@nixpkgs.nixlore.dev>
In-Reply-To: <376477@nixpkgs.nixlore.dev>
References: <376477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376477#issuecomment-2646306921
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would have squash merged, but this needs another force push and/or rebase to trigger GitHub Actions again, which didn't properly run previously.

I agree with @dbaynard, please run nixfmt first, then update the package on the second commit - making sure the second commit is not violating nixfmt in itself.

Please also make sure the commits' subject lines follow out guidelines, so probably `fusuma: run nixfmt` and `fusuma: 3.5.0 -> 3.7.0`.
