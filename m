From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: add `rocmPath` to `LD_LIBRARY_PATH` in wrapper
Date: Tue, 02 Jul 2024 15:06:49 +0000
Message-ID: <323900.c2203477309@nixpkgs.nixlore.dev>
In-Reply-To: <323900@nixpkgs.nixlore.dev>
References: <323900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323900#issuecomment-2203477309
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's curious rocm libraries don't end up in the runpath, because they are visible during the build
