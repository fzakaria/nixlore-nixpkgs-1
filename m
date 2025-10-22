From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs/wrapper.nix: link included executables by their resolved paths
Date: Wed, 22 Oct 2025 11:56:53 +0000
Message-ID: <395705.c3432001189@nixpkgs.nixlore.dev>
In-Reply-To: <395705@nixpkgs.nixlore.dev>
References: <395705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395705#issuecomment-3432001189
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ight, hello from the ~~future~~ October 2025, `lib.getExe prettier` is not a symlink anymore, nor is `lib.getExe bash-language-server` (the only other JS-based editing tool i could think of), so the exact tools i cared about aren't problematic anymore. on the other hand, `lndir` still keeps relative links.

is this patch still relevant?
