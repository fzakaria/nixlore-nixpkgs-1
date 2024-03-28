From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: use --subst-var-by
Date: Thu, 28 Mar 2024 14:49:03 +0000
Message-ID: <299617.c2025412324@nixpkgs.nixlore.dev>
In-Reply-To: <299617@nixpkgs.nixlore.dev>
References: <299617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299617#issuecomment-2025412324
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems like `--replace-fail` would be the better choice here, if any of these _do_ fail the manual has broken and we want to know about it

We should rather make `--subst-var-by` fail in that case.
