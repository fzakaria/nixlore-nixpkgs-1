From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor tailscale nginx-auth module
Date: Wed, 20 Mar 2024 08:52:40 +0000
Message-ID: <293954.r1948261593@nixpkgs.nixlore.dev>
In-Reply-To: <293954@nixpkgs.nixlore.dev>
References: <293954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293954#pullrequestreview-1948261593
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news! Thanks for bringing this to attention.

Do you think it would make sense to wait for results of the upstream issue you linked? I.e. merging this before a rename means, that the program is confusingly still called tailscale-nginx-auth and that it's missing the '/auth-forward' endpoint, suggested in https://github.com/tailscale/tailscale/issues/4680.
