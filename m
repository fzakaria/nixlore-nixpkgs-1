From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] electron{-source,-bin,-chromedriver}: updates
Date: Wed, 09 Jul 2025 22:03:42 +0000
Message-ID: <422423.c3054225925@nixpkgs.nixlore.dev>
In-Reply-To: <422423@nixpkgs.nixlore.dev>
References: <422423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422423#issuecomment-3054225925
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be bad practice to just send minor/patch electron updates to master without completely checking if they build or not?

And in the rare case that the build fails on hydra, we just revert, so the previously cached build can be used until we figure out the issue.
