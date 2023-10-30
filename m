From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep-all: 0.9.6 -> 1.0.0-alpha.5
Date: Mon, 30 Oct 2023 19:19:47 +0000
Message-ID: <264362.r1704907994@nixpkgs.nixlore.dev>
In-Reply-To: <264362@nixpkgs.nixlore.dev>
References: <264362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264362#pullrequestreview-1704907994
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 264362` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ripgrep-all

``rga`` and ``rga-fzf`` work as expected, but there are also two binaries in  ``/bin`` dir that I didn't recognize and seem to be "internal" tools:
``rga-fzf-open`` and ``rga-preproc``.
Not sure if they should be in ``/bin``.

Reviewed-by: magnetophon <magnetophon@users.noreply.github.com>
