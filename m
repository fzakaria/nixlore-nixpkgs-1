From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: update to new minor versions
Date: Thu, 14 Nov 2024 21:02:39 +0000
Message-ID: <355965.c2477403690@nixpkgs.nixlore.dev>
In-Reply-To: <355965@nixpkgs.nixlore.dev>
References: <355965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355965#issuecomment-2477403690
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tagging as security-relevant for CVE-2024-10976, CVE-2024-10977, CVE-2024-10978, CVE_2024-10979.

> Does that make sense? Or is the number of rebuilds allowed into master limited for a different reason?

I think it's perfectly reasonable as-is given the kinds of rebuilds.
Also, we get security fixes out quicker and I can finally get rid of postgresql_12.

Backporting to 24.05 will require manual action.
