From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbkvm: 0.2.0 -> 0.3.0
Date: Mon, 16 Jun 2025 21:12:17 +0000
Message-ID: <417085.r2933533290@nixpkgs.nixlore.dev>
In-Reply-To: <417085@nixpkgs.nixlore.dev>
References: <417085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417085#pullrequestreview-2933533290
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, thanks!

There's some conflicting license information in the upstream `usbkvm` repo, where the `app/net.carrotindustries.usbkvm.metainfo.xml` file states that it's licensed under `GPL-3.0+`, whereas the README states it's just `GPLv3`. I reached out to the author for clarification, in the meantime it seems fine to change it to `GPL-3.0+` in the meta attrset.

Reviewed-by: lschuermann <lschuermann@users.noreply.github.com>
