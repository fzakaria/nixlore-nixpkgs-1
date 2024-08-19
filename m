From: "IQubic" <IQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Mon, 19 Aug 2024 00:41:24 +0000
Message-ID: <332957.c2295467541@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2295467541
X-GitHub-Login: IQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

easyeffects is also broken too, for much the same reasons.  I assume it's `time` that's broken here, as that's what the compilation error implies.
