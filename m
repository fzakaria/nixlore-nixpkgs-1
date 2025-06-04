From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc: fix missing include
Date: Wed, 04 Jun 2025 14:01:56 +0000
Message-ID: <413829.r2896870525@nixpkgs.nixlore.dev>
In-Reply-To: <413829@nixpkgs.nixlore.dev>
References: <413829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413829#pullrequestreview-2896870525
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

except elementsd-simplicity (already broken before miniupnpc update to 2.3.3) all packages build on [aarch64-linux](https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/15437111191/job/43445949861)

in the gha runner nixpkgs-review for this on x86_64-linux is unlikely to finish before the 6h limit. previous [run](https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/15435891414/job/43442170344) for the update pr

maybe [darwin](https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/15444114391) runners will be able to.

Reviewed-by: phanirithvij <phanirithvij@users.noreply.github.com>
