From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: 0.20.15 -> 1.5.0
Date: Fri, 16 Aug 2024 10:56:29 +0000
Message-ID: <329226.c2293291928@nixpkgs.nixlore.dev>
In-Reply-To: <329226@nixpkgs.nixlore.dev>
References: <329226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329226#issuecomment-2293291928
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fixed the errors that made your package not compile on the main branch. But that doesn't fix the root cause, I am pretty current the compilation failure is due maturin running with `--features=all` instead of the `--all-features` flag.

I tried with the latest 1.5.0 and am getting another error, do you think it's related to the --features=all flag?
