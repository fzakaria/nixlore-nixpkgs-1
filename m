From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno-cli: fix build with noBrokenSymlinks
Date: Wed, 12 Feb 2025 18:14:47 +0000
Message-ID: <381498.r2612824868@nixpkgs.nixlore.dev>
In-Reply-To: <381498@nixpkgs.nixlore.dev>
References: <381498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381498#pullrequestreview-2612824868
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So in this case, we manually delete some dependencies.

Thus, we also need to manually remove symlinks pointing at those.

LGTM.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
