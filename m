From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.timescaledb_toolkit: 1.16.0 -> 1.18.0
Date: Sat, 02 Dec 2023 20:44:11 +0000
Message-ID: <270909.c1837249415@nixpkgs.nixlore.dev>
In-Reply-To: <270909@nixpkgs.nixlore.dev>
References: <270909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270909#issuecomment-1837249415
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a upstream issue to support https://github.com/timescale/timescaledb-toolkit/issues/775 which looks to have been solved in main.

It looks like a new version has been released three days ago: 1.18.0. cargo-pgrx has been bumped to 0.10.2. Maybe an idea to update this PR to use 1.18.0?
