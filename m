From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_gfx: mark broken on darwin
Date: Wed, 07 May 2025 15:20:39 +0000
Message-ID: <404949.c2859023929@nixpkgs.nixlore.dev>
In-Reply-To: <404949@nixpkgs.nixlore.dev>
References: <404949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404949#issuecomment-2859023929
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noted during nixpkgs-review of #380263. Already broken on master, but darwin still tries to rebuild unsuccessfully on bump of binaryen and emscripten.
