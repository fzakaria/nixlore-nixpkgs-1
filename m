From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-macport: 29.4 -> 30.1
Date: Sun, 30 Mar 2025 01:53:56 +0000
Message-ID: <393512.rc2020045761@nixpkgs.nixlore.dev>
In-Reply-To: <393512.patch.cd9a65c08629@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev> <393512.patch.cd9a65c08629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512#discussion_r2020045761
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix

FYI, release 25.05 is [on the way][1].  If the new fork is not ready for 25.05, it may be a good idea to backport security patches to older versions so that users can use emacs-macport without `NIXPKGS_ALLOW_INSECURE`.

Security patches of `emacs` (not `emacs-macport`) can be fetched from `emacs` source repo or "stolen" from other distributions such as [Gentoo][2].  I am not sure if `emacs-macport` needs extra security patches though.

[1]: https://github.com/NixOS/nixpkgs/issues/390768
[2]: https://cgit.gentoo.org/proj/emacs-patches.git
