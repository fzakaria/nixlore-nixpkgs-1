From: "abbec" <abbec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clippy not working for cross targets
Date: Mon, 08 Jan 2024 10:16:09 +0000
Message-ID: <278508.c1880715311@nixpkgs.nixlore.dev>
In-Reply-To: <278508@nixpkgs.nixlore.dev>
References: <278508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278508#issuecomment-1880715311
X-GitHub-Login: abbec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fair. so we need a wrapper for clippy-driver that inserts the correct sysroot

Did a hacky workaround that did just that, which seems to do the trick.
