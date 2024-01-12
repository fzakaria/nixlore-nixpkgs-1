From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hedgedoc hardening regresses Sqlite backend
Date: Fri, 12 Jan 2024 21:50:20 +0000
Message-ID: <280588.c1889994076@nixpkgs.nixlore.dev>
In-Reply-To: <280588@nixpkgs.nixlore.dev>
References: <280588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280588#issuecomment-1889994076
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I found that moving `/var/lib/codimd/db.codimd.sqlite` to `/var/lib/hedgedoc/db.hedgedoc.sqlite` (and updating `services.hedgedoc.settings.db.storage`) avoids the issue.
