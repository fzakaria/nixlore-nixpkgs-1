From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `localectl` can't find the `xkb` x11-keymap files
Date: Sun, 03 Nov 2024 09:31:30 +0000
Message-ID: <345957.c2453358911@nixpkgs.nixlore.dev>
In-Reply-To: <345957@nixpkgs.nixlore.dev>
References: <345957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345957#issuecomment-2453358911
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yup. this also applies to `list-x11-keymap-variants`. however, completion for `setxkbmap` works.
`localectl set-x11-keymap` correctly errors about not being able to change settings on nixos
