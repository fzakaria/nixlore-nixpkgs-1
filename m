From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: --sudo --ask-sudo-password fails with sudo-rs
Date: Sat, 12 Apr 2025 17:51:29 +0000
Message-ID: <371156.c2798925856@nixpkgs.nixlore.dev>
In-Reply-To: <371156@nixpkgs.nixlore.dev>
References: <371156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371156#issuecomment-2798925856
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just so people know, upstream has since added cli and env var prompt config support, so this is now solved and works correctly.

For more information see https://github.com/trifectatechfoundation/sudo-rs/issues/842
