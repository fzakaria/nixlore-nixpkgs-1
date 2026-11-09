From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Mon, 09 Nov 2026 03:54:01 +0000
Message-ID: <406725.c6731828764@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-6731828764
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello @different-error. could you check ZHF? nixos/tests/nordvpn fails only on aarch64-linux: verify_kernel_modules_loaded() asserts tun is listed by lsmod, but on aarch64 CONFIG_TUN=y (built-in), so it never appears there. x86_64 passes, and the package/module itself build fine — this is a test-only failure added by #547437 (introduced in the current ZHF run #584347).
