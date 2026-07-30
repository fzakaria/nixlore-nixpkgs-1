From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from PCRE to PCRE2
Date: Thu, 30 Jul 2026 12:46:34 +0000
Message-ID: <356387.c5130993089@nixpkgs.nixlore.dev>
In-Reply-To: <356387@nixpkgs.nixlore.dev>
References: <356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-5130993089
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  ldmud (unfree) @cpu

~~I will pursue this with upstream.~~

Edit: There's a yet-to-be-merged [fix upstream](https://github.com/amotzkau/ldmud/commit/421ae90e611b3a4816bf52d84abfdcc73bf999b7). I'll look at cherry-picking as a patch.

Edit 2: Here's a tested PR, https://github.com/NixOS/nixpkgs/pull/548502
