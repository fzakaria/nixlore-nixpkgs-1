From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-07-15
Date: Wed, 23 Jul 2025 13:02:39 +0000
Message-ID: <425387.c3108141091@nixpkgs.nixlore.dev>
In-Reply-To: <425387@nixpkgs.nixlore.dev>
References: <425387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425387#issuecomment-3108141091
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how this works, but would be good if a regression in the generic builder from previous staging-next that caused issues with `dockerTools.streamLayeredImage` used with the argument `enableFakechroot = true` (and potentially other things). Could be fixed as part of this.

I think I found the cause and a potential solution:
https://github.com/NixOS/nixpkgs/pull/417132#issuecomment-3106656222
