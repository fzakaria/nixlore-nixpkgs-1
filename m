From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Tue, 03 Dec 2024 22:21:26 +0000
Message-ID: <361573.c2515669748@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#issuecomment-2515669748
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why that? zfs works totally fine with LTS kernels and as long as you dont have bleeding edge hardware that really requires a super recent kernel there is no issue with that IMHO. I'd judge more about the use cases and not about the kernel version, if there is not really a use case for having zfs in your setup, it might be not the best ideas anyways in the first place.

This is getting into off-topic, but yes. My usecase is that I want checksums, snapshoting and rollbacks for an impermanence setup. Also my thinkpad is so new that it has no wifi on 6.6.
