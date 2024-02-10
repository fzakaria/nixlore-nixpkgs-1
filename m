From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Sat, 10 Feb 2024 11:16:50 +0000
Message-ID: <278454.c1936977349@nixpkgs.nixlore.dev>
In-Reply-To: <278454@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#issuecomment-1936977349
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I see no way to override this without a patch.

IMO it's fine to `substitueInpPlace` during `postPatch` to patch it.
