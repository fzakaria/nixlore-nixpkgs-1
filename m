From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`nixos-rebuild_=E2=80=93use-remote-sudo`_prompts_me_for_a_p?= =?utf-8?q?assword_3_times?=
Date: Thu, 14 Nov 2024 01:36:21 +0000
Message-ID: <355746.c2475169830@nixpkgs.nixlore.dev>
In-Reply-To: <355746@nixpkgs.nixlore.dev>
References: <355746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355746#issuecomment-2475169830
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the reason for this is that `nixos-rebuild` uses 3 separate SSH sessions. When building on remote root with password auth, it also requires 3 password entries.
