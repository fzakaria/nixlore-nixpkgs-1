From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Sat, 03 Feb 2024 10:38:00 +0000
Message-ID: <278454.c1925271508@nixpkgs.nixlore.dev>
In-Reply-To: <278454@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#issuecomment-1925271508
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu @ambroisie @mweinelt @h7x4 I found a way to make NLP ingredients recognition using `crfpp` work !
So I added the changes to this PR.
It required another change in mealie's code, that I proposed to upstream as well.

I'll wait for https://github.com/mealie-recipes/mealie/pull/3102 to be merged and will remove any patch that got accepted into upstream
