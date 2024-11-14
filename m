From: "muradbu" <muradbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`nixos-rebuild_=E2=80=93use-remote-sudo`_prompts_me_for_a_p?= =?utf-8?q?assword_3_times?=
Date: Thu, 14 Nov 2024 13:19:56 +0000
Message-ID: <355746.c2476340749@nixpkgs.nixlore.dev>
In-Reply-To: <355746@nixpkgs.nixlore.dev>
References: <355746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355746#issuecomment-2476340749
X-GitHub-Login: muradbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the reason for this is that `nixos-rebuild` uses 3 separate SSH sessions. When building on remote root with password auth, it also requires 3 password entries.

This was also confirmed in [Discourse](https://discourse.nixos.org/t/nixos-rebuild-use-remote-sudo-prompts-me-for-a-password-3-times/56003/4). It seemed unlikely to me that this was intended design so I assumed it must be a bug. 

Is it possible to have nixos-rebuild source the password from a secrets manager, similar to Ansible? Or is there a community project that focuses on remote deployments?
