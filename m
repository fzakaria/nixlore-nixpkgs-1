From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ImagePNGLibpng: 0.57 -> 0.59
Date: Wed, 25 Jun 2025 09:20:07 +0000
Message-ID: <419622.r2957378698@nixpkgs.nixlore.dev>
In-Reply-To: <419622@nixpkgs.nixlore.dev>
References: <419622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419622#pullrequestreview-2957378698
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Note that adding `rec` and interpolating the version in the URL is not usually done in perlPackages as this could be removed when we do a bulk update. As there is usually, but not always, a 1:1 between the version string in the filename and the package.

Reviewed-by: stigtsp <stigtsp@users.noreply.github.com>
