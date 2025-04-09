From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] mattermostLatest: 10.4.2 -> 10.4.4
Date: Wed, 09 Apr 2025 01:00:15 +0000
Message-ID: <394366.c2787986759@nixpkgs.nixlore.dev>
In-Reply-To: <394366@nixpkgs.nixlore.dev>
References: <394366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394366#issuecomment-2787986759
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the future I think we can just mark every autoupdate to latest for backport. I believe latest is on 10.6 now. (However, stable is now 10.5, since the ESR version just got bumped, so those will need to be done against 24.11 this way for 9.11.x). 

Thanks for the backport, btw, just even less manual work is necessary :-)
