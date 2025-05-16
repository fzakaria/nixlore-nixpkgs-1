From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ranger: Can't `. ranger` to keep current directory
Date: Fri, 16 May 2025 17:48:29 +0000
Message-ID: <265438.c2887341735@nixpkgs.nixlore.dev>
In-Reply-To: <265438@nixpkgs.nixlore.dev>
References: <265438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265438#issuecomment-2887341735
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jennifgcrl, doesn't that break image previews? (I suppose that depends on the method you use for them. But any method that expects to find a binary somewhere wouldn't know about the paths in the Nix store.)

Maybe also the common `file(1)` non-image previews.

The wrapper adds those to PATH I believe, to make Ranger able to find them.
