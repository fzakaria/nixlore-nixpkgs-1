From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_GitHub_Actions_eval_doesn=E2=80=99t_fail_on_evaluation_warn?= =?utf-8?q?ings?=
Date: Sun, 05 Jan 2025 22:08:29 +0000
Message-ID: <371223.c2571766531@nixpkgs.nixlore.dev>
In-Reply-To: <371223@nixpkgs.nixlore.dev>
References: <371223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371223#issuecomment-2571766531
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s not quite enough; `pkgs/top-level/nixpkgs-basic-release-checks.nix` also aborts on non‐warning traces. I’d recommend following the logic there, as there are some other subtle channel‐blocking checks that aren’t related to warnings that I’m guessing the current eval CI doesn’t catch.
