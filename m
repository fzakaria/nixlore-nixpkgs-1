From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin and bitcoin-knots (gpg) verification
Date: Thu, 14 Aug 2025 16:16:11 +0000
Message-ID: <425555.r3121211177@nixpkgs.nixlore.dev>
In-Reply-To: <425555@nixpkgs.nixlore.dev>
References: <425555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425555#pullrequestreview-3121211177
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I've checked achow101's fingerprint.

I've exercised various failure cases by
* removing achow101's gpg key from the sources
* removing achow101's signature from SHA256SUMS.asc
* changing the hash in SHA256SUMS (after disabling the gpg signature checks)
* removing the required line from SHA256SUMS (after disabling the gpg signature checks)

They all will cause a build failure as expected.

Reviewed-by: roconnor <roconnor@users.noreply.github.com>
