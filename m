From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-vet: fix compilation on darwin
Date: Mon, 06 Jan 2025 13:33:18 +0000
Message-ID: <370510.c2573121111@nixpkgs.nixlore.dev>
In-Reply-To: <370510@nixpkgs.nixlore.dev>
References: <370510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370510#issuecomment-2573121111
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this, also just ran into this issue (the missing `zlib.h` header)!

Maybe it also makes sense to update to cargo-vet 0.10.0 at the same time? 🤔 Or maybe that's the other issue you mentioned, which prevents the (auto-)update from working.

Anyway, thanks again! :)
