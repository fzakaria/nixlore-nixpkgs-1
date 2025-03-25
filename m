From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix propagatedUserEnvPkgs when __structuredAttrs is true again
Date: Tue, 25 Mar 2025 08:03:20 +0000
Message-ID: <392928.r2712754668@nixpkgs.nixlore.dev>
In-Reply-To: <392928@nixpkgs.nixlore.dev>
References: <392928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392928#pullrequestreview-2712754668
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ah, I even thought about this part in the fir PR - but then assumed that "nobody is going to pass an empty string as the first pkg anyway, so it should be fine". Didn't think about `null`.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
