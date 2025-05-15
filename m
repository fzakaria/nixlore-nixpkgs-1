From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GitHub_Actions_eval_still_doesn=E2=80=99t_check_every_chann?= =?utf-8?q?el=E2=80=90blocking_eval_issue?=
Date: Thu, 15 May 2025 18:43:47 +0000
Message-ID: <393430.c2884758215@nixpkgs.nixlore.dev>
In-Reply-To: <393430@nixpkgs.nixlore.dev>
References: <393430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393430#issuecomment-2884758215
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see the connection between [#406825](https://github.com/NixOS/nixpkgs/pull/406825) and this issue, yet

Well, this issue is quite vague, and that PR does aim to address “there were parts of `pkgs/top-level/nixpkgs-basic-release-checks.nix` that aren’t implemented still too”. But I agree that we’ll need to evaluate `tarball` too to catch the example case I linked.
