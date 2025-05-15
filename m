From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GitHub_Actions_eval_still_doesn=E2=80=99t_check_every_chann?= =?utf-8?q?el=E2=80=90blocking_eval_issue?=
Date: Thu, 15 May 2025 18:45:34 +0000
Message-ID: <393430.c2884762329@nixpkgs.nixlore.dev>
In-Reply-To: <393430@nixpkgs.nixlore.dev>
References: <393430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393430#issuecomment-2884762329
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to go as far as building `tarball`, but that's a bit tricky because it depends(?) on lib tests. We already eval `tarball` with the flake checks, but I'll probably make a separate workflow for it entirely.
