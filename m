From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: 1.78.1 -> 1.78.3
Date: Sun, 14 Jan 2024 21:58:26 +0000
Message-ID: <279871.c1891084110@nixpkgs.nixlore.dev>
In-Reply-To: <279871@nixpkgs.nixlore.dev>
References: <279871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279871#issuecomment-1891084110
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected `gjs` test suite regression down to `mesa` update in be9351cb7cbd712c20d35282226288f7321809b8 `mesa: 23.3.1 -> 23.3.2`.

Reverting be9351cb7cbd712c20d35282226288f7321809b8 `mesa: 23.3.1 -> 23.3.2` restores the test.

UPDATE: added the comment as https://github.com/NixOS/nixpkgs/pull/277570#issuecomment-1891084198
