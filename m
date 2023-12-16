From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.system-monitor-next: Patch to fix runtime errors
Date: Sat, 16 Dec 2023 19:34:26 +0000
Message-ID: <274140.c1858913941@nixpkgs.nixlore.dev>
In-Reply-To: <274140@nixpkgs.nixlore.dev>
References: <274140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274140#issuecomment-1858913941
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure a rename/alias makes sense given that the upstream extension ID is different (`system-monitor@paradoxxx.zero.gmail.com` vs. `system-monitor-next@paradoxxx.zero.gmail.com`). Enabling one won’t enable the other, settings aren’t shared, etc.
