From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Sat, 10 Feb 2024 08:52:54 +0000
Message-ID: <278454.c1936937580@nixpkgs.nixlore.dev>
In-Reply-To: <278454@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#issuecomment-1936937580
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually that's hardcoded:
- https://github.com/mealie-recipes/mealie/blob/42a33cd993b4638f181d4083a7c5d21bf110e4e4/mealie/__init__.py#L1
- https://github.com/mealie-recipes/mealie/blob/mealie-next/mealie/core/settings/static.py#L5C1-L5C12

And I see no way to override this without a patch.. That may be worth a PR on the repository, that would get it from env var
