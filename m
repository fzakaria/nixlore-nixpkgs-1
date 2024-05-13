From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: use full path in EDITOR environment variable
Date: Mon, 13 May 2024 14:16:33 +0000
Message-ID: <311157.c2107698993@nixpkgs.nixlore.dev>
In-Reply-To: <311157@nixpkgs.nixlore.dev>
References: <311157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311157#issuecomment-2107698993
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a good point and for the Emacs part, I'd agree. If there is only supposed to be a single instance of something, that instance should also be used. For the case of `emacsclient`, I'd absolutely agree. However, the `emacseditor` script also contains `--alternate-editor` which points at an absolute emacs path again.

Much more of an edge-case but the problem is still evident.
