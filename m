From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: Sorts RECORD file in wheel archives to make them deterministic
Date: Wed, 09 Apr 2025 07:01:04 +0000
Message-ID: <397290.r2752239078@nixpkgs.nixlore.dev>
In-Reply-To: <397290@nixpkgs.nixlore.dev>
References: <397290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397290#pullrequestreview-2752239078
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As you say in https://github.com/NixOS/nixpkgs/issues/384708#issuecomment-2788328726 it's a dilemma whether we should apply this fix 'surgically' to packages that are known to be affected, or to the 'global' `setuptools` package.

I think applying it 'surgically' in nixpkgs while discussing it for 'global' inclusion upstream might be a reasonable start.

Reviewed-by: raboof <raboof@users.noreply.github.com>
