From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pinocchio: Disable test that fails on darwin
Date: Sun, 24 Nov 2024 14:46:56 +0000
Message-ID: <358668.r2456729347@nixpkgs.nixlore.dev>
In-Reply-To: <358668@nixpkgs.nixlore.dev>
References: <358668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358668#pullrequestreview-2456729347
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks !
I suggest to remove an extra (), but this is not blocking for me.

The only difference with https://hydra.nixos.org/build/279617181 which was working is https://github.com/NixOS/nixpkgs/pull/357288, so I guess this is just a flaky test, which require too much resources on some infra. 

Upstream deactivation was because of github actions runners, but I can't reproduce that on my hardware.

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
