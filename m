From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: intermittent suspend resume failure on proprietary drivers due to systemd freezing
Date: Fri, 27 Jun 2025 20:17:37 +0000
Message-ID: <371058.c3014263543@nixpkgs.nixlore.dev>
In-Reply-To: <371058@nixpkgs.nixlore.dev>
References: <371058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371058#issuecomment-3014263543
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting up gnome suspend/resume cracked it for me: https://discourse.nixos.org/t/suspend-problem/54033/28

The idea is to sigstop gnome before suspend and sigcont it after.
