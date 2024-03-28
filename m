From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: use --subst-var-by
Date: Thu, 28 Mar 2024 13:52:14 +0000
Message-ID: <299617.r1966291491@nixpkgs.nixlore.dev>
In-Reply-To: <299617@nixpkgs.nixlore.dev>
References: <299617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299617#pullrequestreview-1966291491
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like `--replace-fail` would be the better choice here, if any of these *do* fail the manual has broken and we want to know about it
