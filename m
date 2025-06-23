From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: don't set KDF rounds for host keys
Date: Mon, 23 Jun 2025 04:43:05 +0000
Message-ID: <415385.c2994899261@nixpkgs.nixlore.dev>
In-Reply-To: <415385@nixpkgs.nixlore.dev>
References: <415385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415385#issuecomment-2994899261
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssh.tests (inc. borgbackup, initrd, normal, etc) look fine with this. We also had no internal consumers in nixpkgs. Re-requested @tomfitzhenry. If we type this attrset it should be in a future PR (and would be a welcome change). :smile:
