From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] seafile-server: 11.0.12 -> 12.0.7
Date: Mon, 14 Jul 2025 21:49:34 +0000
Message-ID: <369550.c3071142963@nixpkgs.nixlore.dev>
In-Reply-To: <369550@nixpkgs.nixlore.dev>
References: <369550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369550#issuecomment-3071142963
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of major version 13: https://manual.seafile.com/13.0/upgrade/upgrade_notes_for_13.0.x/#important-release-changes
> Deploying Seafile with binary package is no longer supported for community edition. We recommend you to migrate your existing Seafile deployment to docker based.

I will be moving my own installation to a docker-based setup, as keeping this module working has not been worth the effort. @schmittlauch unless you wish to keep maintaining this module yourself, I will soon file a PR to have it removed, as well as the seafile-server and seahub derivations.
