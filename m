From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdk-pixbuf: enable other loaders, disable ani loader
Date: Wed, 08 May 2024 07:21:57 +0000
Message-ID: <308976.c2099915064@nixpkgs.nixlore.dev>
In-Reply-To: <308976@nixpkgs.nixlore.dev>
References: <308976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308976#issuecomment-2099915064
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`quodlibet-full` fails its test suite with `E   gi.repository.GLib.GError: gdk-pixbuf-error-quark: Couldn’t recognize the image file format for file “/build/source/tests/data/image.bmp” (3)`, it's fixed if I cherry pick these commits on top.
