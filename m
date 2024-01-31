From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 31 Jan 2024 13:20:45 +0000
Message-ID: <278454.c1919091937@nixpkgs.nixlore.dev>
In-Reply-To: <278454@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#issuecomment-1919091937
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie Because of the migration to `pydantic` v2, it breaks everything, a lot of the tests, and it seams that `mealie` just doesn't work anymore. At least I couldn't `poetry run pytest` on it directly.
I'm doing the changes now, and will propose a PR upstream, but I may want to put the changes as a patch file for now as the rest may take a while to get sorted, reviewed, cleaned, merged.

Also as I am not a contributor to `mealie`, there are some things going wrong in the code that is really difficult for me to debug, so I may need some external help on this.
For now I already have some things, you can check https://github.com/litchipi/mealie on branches `fixup_mealie_next` and `fixup_v1_1_0`
