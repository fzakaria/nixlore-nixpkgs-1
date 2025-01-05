From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?GitHub_Actions_eval_doesn=E2=80=99t_fail_on_evaluation_warnings?=
Date: Sun, 05 Jan 2025 19:16:24 +0000
Message-ID: <371223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371223
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As reported in https://github.com/NixOS/nixpkgs/pull/370661#issuecomment-2570011805, ofborg-eval would fail when evaluation of the Nixpkgs jobset produced warnings, but the GitHub Actions eval doesn’t. This can lead to the channel being unexpectedly blocked by the `release-checks` job.

cc @infinisil @Mic92 @JohnRTitor @wolfgangwalther (not sure exactly who to ping for this)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371223
