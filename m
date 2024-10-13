From: "vimpostor" <vimpostor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blobdrop: init at 2.1
Date: Sun, 13 Oct 2024 15:04:55 +0000
Message-ID: <346632.c2409013695@nixpkgs.nixlore.dev>
In-Reply-To: <346632@nixpkgs.nixlore.dev>
References: <346632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346632#issuecomment-2409013695
X-GitHub-Login: vimpostor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: I haven't figured out how to get it building on darwin, (clang18Stdenv doesn't seem to work)

Correct, the last stable release does not support MacOS, see https://github.com/vimpostor/blobdrop/issues/7.
Even if you get it compiling, its default behaviour would be a little broken.

The next stable release will support MacOS (although care might have to be taken regarding using libc++ vs libstdc++).
So in the meantime, this package looks good from my point of view.
