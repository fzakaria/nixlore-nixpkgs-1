From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] forgejo: refactor to support multiple versions, 7.0.5 -> 8.0.0, forgejo-lts: init at 7.0.6
Date: Wed, 31 Jul 2024 11:28:31 +0000
Message-ID: <331187.r2209896391@nixpkgs.nixlore.dev>
In-Reply-To: <331187@nixpkgs.nixlore.dev>
References: <331187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331187#pullrequestreview-2209896391
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My one question is whether we should default to `forgejo-lts` always, or have something similar to Nextcloud:

* each package is named explicitly with its major version (`forgejo_7`, `forgejo_8`, potentially an alias from `forgejo_lts` to `forgejo_7`).
* set the `package` default depending on `system.stateVersion`, with warnings when the package is "too old".
