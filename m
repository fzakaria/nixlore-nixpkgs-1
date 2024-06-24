From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc on staging
Date: Mon, 24 Jun 2024 18:18:35 +0000
Message-ID: <318674.c2187149492@nixpkgs.nixlore.dev>
In-Reply-To: <318674@nixpkgs.nixlore.dev>
References: <318674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318674#issuecomment-2187149492
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think for Wine, for now, it would be OK to have a `pkgsMingw` just as we have a `pkgsi686`. It is ugly, but is less bad than saying "fuck it, `pkgsCross` is OK to use". I don't love this at all, of course :)
