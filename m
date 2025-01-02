From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: shellcheck when cross-compiling x86_64 -> aarch64
Date: Thu, 02 Jan 2025 03:11:47 +0000
Message-ID: <370078.c2567248708@nixpkgs.nixlore.dev>
In-Reply-To: <370078@nixpkgs.nixlore.dev>
References: <370078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370078#issuecomment-2567248708
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whilst this doesn't fix cross-compiling shellcheck, #370109 changes `nixos-firewall-tool` to depend on the build `shellcheck` instead of the host version.
