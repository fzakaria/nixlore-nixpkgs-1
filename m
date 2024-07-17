From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_fishPlugins.hydro:_2022-02-21_=E2=86=92_2024-03?= =?utf-8?q?-24?=
Date: Wed, 17 Jul 2024 01:34:58 +0000
Message-ID: <327422.c2232148587@nixpkgs.nixlore.dev>
In-Reply-To: <327422@nixpkgs.nixlore.dev>
References: <327422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327422#issuecomment-2232148587
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty new to Nix, what would removing `with lib;` accomplish?

Nixing that suggestion, not needed. If you want more info on why not to use `with lib;`, see #208242 and https://nix.dev/guides/best-practices#with-scopes. everything else looks good though, so no need to merge that, it's good to merge as-is.
