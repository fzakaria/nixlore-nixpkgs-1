From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitstatus on x86_64-darwin
Date: Mon, 25 Nov 2024 22:14:51 +0000
Message-ID: <358116.c2499146528@nixpkgs.nixlore.dev>
In-Reply-To: <358116@nixpkgs.nixlore.dev>
References: <358116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358116#issuecomment-2499146528
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's try to unpoison hydra instead by introducing minor rebuild to see if it was this derivation corruption, or something deeper in the build chain:
- https://github.com/NixOS/nixpkgs/pull/359133
