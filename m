From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: move phpPackage default into option
Date: Thu, 24 Jul 2025 14:31:37 +0000
Message-ID: <423792.r3051933685@nixpkgs.nixlore.dev>
In-Reply-To: <423792@nixpkgs.nixlore.dev>
References: <423792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423792#pullrequestreview-3051933685
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While I personally don't see the benefit in doing this, the change itself doesn't hurt (except reminding me that if I'll ever need to touch that option again, I'll remove this `mkPackageOption`-thingy), so I'll merge.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
