From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustup: 1.26.0 -> 1.27.1
Date: Sat, 10 Aug 2024 13:50:23 +0000
Message-ID: <332809.c2281880193@nixpkgs.nixlore.dev>
In-Reply-To: <332809@nixpkgs.nixlore.dev>
References: <332809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332809#issuecomment-2281880193
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should just manually bump `time` for now so `rustup` doesn’t break on unstable and figure out how to get 1.27.1 working at a later date? Although it’s slightly concerning just how old our current version is.
