From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud31: init at 31.0.0
Date: Tue, 25 Feb 2025 19:31:29 +0000
Message-ID: <385060.c2683077594@nixpkgs.nixlore.dev>
In-Reply-To: <385060@nixpkgs.nixlore.dev>
References: <385060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385060#issuecomment-2683077594
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend looking at the old commits adding a new major version for what needs to be done.
New major versions always involve a little fiddling in here since we have no reasonable way to detect N+2 upgrades (nextcloud only allows moving one version forward), so the code is tries to communicate that via warnings which need regular adjustments.
