From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantalaimon: fix startup
Date: Wed, 04 Sep 2024 19:49:45 +0000
Message-ID: <339611.r2281109102@nixpkgs.nixlore.dev>
In-Reply-To: <339611@nixpkgs.nixlore.dev>
References: <339611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339611#pullrequestreview-2281109102
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

There is an [upstream‐endorsed](https://github.com/matrix-org/pantalaimon/issues/168#issuecomment-2324927448) fork at https://gitlab.com/greenbeast/pantalaimon that we should consider switching to, though it seems like it might replace the original repository soon anyway, and it doesn’t look like it has done anything about the libolm dependency.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
