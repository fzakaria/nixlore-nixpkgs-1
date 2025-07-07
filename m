From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add gtk3 to lib.makeLibraryPath
Date: Mon, 07 Jul 2025 20:59:09 +0000
Message-ID: <423310.c3046505876@nixpkgs.nixlore.dev>
In-Reply-To: <423310@nixpkgs.nixlore.dev>
References: <423310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423310#issuecomment-3046505876
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and 3. you must not push into `nixos-*` branches. Only `master` (for general-purpose new content), `staging` (some mass-rebuild stuff) and `release-*` branches are allowed to push to. `nixos-*` branches are populated by Hydra automatically

(just press Edit, don't close the PR)
