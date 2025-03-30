From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-macport: 29.4 -> 30.1
Date: Sun, 30 Mar 2025 02:37:53 +0000
Message-ID: <393512.rc2020050242@nixpkgs.nixlore.dev>
In-Reply-To: <393512.rc2020045761@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev> <393512.rc2020045761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512#discussion_r2020050242
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix

There are more security fixes between 29.1 and 30.1 such as one for org-mode.

- https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+label%3A%226.topic%3A+emacs%22+label%3A%221.severity%3A+security%22+is%3Aclosed+author%3Ajian-lin
- https://cgit.gentoo.org/proj/emacs-patches.git/log/emacs
