From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: use effectiveStdenv pattern for cudaSupport
Date: Tue, 21 Jan 2025 06:20:41 +0000
Message-ID: <371640.r2563573296@nixpkgs.nixlore.dev>
In-Reply-To: <371640@nixpkgs.nixlore.dev>
References: <371640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371640#pullrequestreview-2563573296
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built with `cudaSupport = true`. Didn't test suitesparse directly, but (possibly) indirectly through jaxopt's tests (-> cvxpy -> cvxopt -> suitesparse) (not sure if it was actually exercised).

Reviewed-by: stephen-huan <stephen-huan@users.noreply.github.com>
