From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-info: fix build
Date: Sat, 31 Aug 2024 16:08:21 +0000
Message-ID: <338155.c2322947543@nixpkgs.nixlore.dev>
In-Reply-To: <338155@nixpkgs.nixlore.dev>
References: <338155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338155#issuecomment-2322947543
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I found [this discussion](https://users.rust-lang.org/t/override-deny-warnings-from-command-line/108969/3) and according to this it needs to be `RUSTFLAGS="--cap-lints allow"`.
With this it builds.. I'll push an update in a minute.
