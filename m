From: "99linesofcode" <99linesofcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_eslint=5Fd:_Failed_to_start_daemon_=E2=80=93_Error:_Timed_o?= =?utf-8?q?ut_waiting_for_config?=
Date: Thu, 27 Mar 2025 20:45:50 +0000
Message-ID: <384888.c2759436711@nixpkgs.nixlore.dev>
In-Reply-To: <384888@nixpkgs.nixlore.dev>
References: <384888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384888#issuecomment-2759436711
X-GitHub-Login: 99linesofcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`eslint_d` doesn't even start because it expects a `eslint.config.js` to be present. The derivation should at the very least provide one so it starts up. I'm assuming that will allow us to pass `--config eslint.config.js` from the command-line.
