From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: install gn-mode.el as well
Date: Mon, 19 Aug 2024 14:01:39 +0000
Message-ID: <333261.c2296656784@nixpkgs.nixlore.dev>
In-Reply-To: <333261@nixpkgs.nixlore.dev>
References: <333261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333261#issuecomment-2296656784
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres The problem is gn-mode on Melpa is obsolete. To receive the updates from upstream, we'd better just install gn-mode.el from the source code.

> (Further, I do not remember cmake installing elisp files; the same situation applies here, [cmake-mode is on MELPA](https://melpa.org/#/cmake-mode).)

Yes, it does! But the difference is that cmake-mode.el is directly taken from the source code of the upstream CMake repo.

https://github.com/user-attachments/assets/74892e13-f902-432e-be0c-bbebd9f18648
