From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutt: fix cross compilation, set strictDeps
Date: Sun, 26 May 2024 23:06:23 +0000
Message-ID: <314869.r2079811014@nixpkgs.nixlore.dev>
In-Reply-To: <314869@nixpkgs.nixlore.dev>
References: <314869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314869#pullrequestreview-2079811014
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, I tested with `nix build -f. pkgsCross.aarch64-multiplatform.mutt`.
Thank you.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
