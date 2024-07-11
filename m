From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: apply patch for CVE-2024-3596
Date: Thu, 11 Jul 2024 21:51:53 +0000
Message-ID: <325962.c2224004585@nixpkgs.nixlore.dev>
In-Reply-To: <325962@nixpkgs.nixlore.dev>
References: <325962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325962#issuecomment-2224004585
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, these are _really_ not `fetchpatch`-able?

Fair point, one of them needed minor adjustments to apply. I've changed the rest to use fetchpatch.
