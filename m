From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GitHub_Actions_eval_still_doesn=E2=80=99t_check_every_chann?= =?utf-8?q?el=E2=80=90blocking_eval_issue?=
Date: Wed, 14 May 2025 20:11:54 +0000
Message-ID: <393430.c2881437793@nixpkgs.nixlore.dev>
In-Reply-To: <393430@nixpkgs.nixlore.dev>
References: <393430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393430#issuecomment-2881437793
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't look like the `nix flake check` step existed at the time, which would explain that. I would like to eval it explicitly even if `nix flake check` does, though... let me see how Hydra does it.
