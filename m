From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tls-eio: init at 1.0.4, and remove incorrect optimization from mdx
Date: Wed, 11 Dec 2024 09:51:15 +0000
Message-ID: <364047.c2535348011@nixpkgs.nixlore.dev>
In-Reply-To: <364047@nixpkgs.nixlore.dev>
References: <364047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364047#issuecomment-2535348011
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl I followed your advice and force-pushed a variant that doesn't contain any controversial changes.

> Instead of the (controversial) first commit, you can simply locally override the mdx library to use the version of logs of your liking.

While I still believe that we should somehow limit the effects of the overriding `logs` to `mdx.bin`, while binding the `mdx` library to the unmodified `logs` as that would simplify everything downstream, I have no idea how to do that, and I don't want that to block the inclusion of `ocamlPackages.tls-eio`.
