From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lisp modules - removal of previous variants
Date: Sun, 26 May 2024 22:41:39 +0000
Message-ID: <304656.c2132418770@nixpkgs.nixlore.dev>
In-Reply-To: <304656@nixpkgs.nixlore.dev>
References: <304656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304656#issuecomment-2132418770
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't help that passing this through the aliases is often not trivial (the underlying code is different, after all), and having a deprecated package reachable from the toplevel throw a warning is simply not allowed (Nixpkgs tarball CI job at Hydra forbids it)…
