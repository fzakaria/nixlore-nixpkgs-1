From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Correct CC/CXX variables are clobbered for almost-static Rust package builds on Darwin
Date: Mon, 25 Nov 2024 13:27:46 +0000
Message-ID: <356783.c2498023748@nixpkgs.nixlore.dev>
In-Reply-To: <356783@nixpkgs.nixlore.dev>
References: <356783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356783#issuecomment-2498023748
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to switch order and it worked for me: https://github.com/NixOS/nixpkgs/pull/358989
