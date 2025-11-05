From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`nixos-rebuild_=E2=80=93use-remote-sudo`_prompts_me_for_a_p?= =?utf-8?q?assword_3_times?=
Date: Wed, 05 Nov 2025 14:59:59 +0000
Message-ID: <355746.c3491710789@nixpkgs.nixlore.dev>
In-Reply-To: <355746@nixpkgs.nixlore.dev>
References: <355746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355746#issuecomment-3491710789
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild-ng` does not allocate a pseudo-TTY for `sudo` when used with `--sudo` (or `--use-remote-sudo` that is a deprecated alias for `--sudo`), instead it asks the user for the `sudo` and stores the password in memory and inject it every time it is needed for a SSH command, bypassing this issue entirely.

Since it is also the default version of `nixos-rebuild`, I will close this issue.
