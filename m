From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub2.12 Hash mismatch in fixed output derivation '/nix/store/bymdgh24nqpbi25rqnl30krcmj2kkxfb-23_CVE-2024-49504.patch.drv
Date: Fri, 20 Jun 2025 16:37:45 +0000
Message-ID: <413965.c2992218959@nixpkgs.nixlore.dev>
In-Reply-To: <413965@nixpkgs.nixlore.dev>
References: <413965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413965#issuecomment-2992218959
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://cgit.git.savannah.gnu.org/cgit/grub.git/patch/?id=13febd78db3cd85dcba67d8ad03ad4d42815f11e

I just noticed that the version of cgit is embedded into the patch file, I wonder if this string is dynamically generated, and will break on every GNU infra upgrade?
