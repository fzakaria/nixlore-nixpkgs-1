From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing libsoup 2.4
Date: Wed, 08 Oct 2025 10:11:47 +0000
Message-ID: <360897.c3380798971@nixpkgs.nixlore.dev>
In-Reply-To: <360897@nixpkgs.nixlore.dev>
References: <360897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360897#issuecomment-3380798971
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In March 2026, new version of webkitgtk will drop support for [libsoup 2.4](https://discourse.gnome.org/t/webkitgtk-is-removing-support-for-libsoup-2/31873). This will result in removal of `webkitgtk_4_0`. Since we backport all webkitgtk releases to stable to get security fixes, we should drop drop the package before branch-off to avoid breakage.
