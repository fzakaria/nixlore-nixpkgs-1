From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_rustup_error_:_rustc_:_=E2=80=9Ccannot_execute:_required_fi?= =?utf-8?q?le_not_found=E2=80=9D=3F?=
Date: Sun, 24 Mar 2024 20:02:44 +0000
Message-ID: <298671.c2016927301@nixpkgs.nixlore.dev>
In-Reply-To: <298671@nixpkgs.nixlore.dev>
References: <298671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298671#issuecomment-2016927301
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than fighting nix by installing dev toolchains globally, [nix.dev](https://nix.dev/tutorials/first-steps/declarative-shell) has a tutorial on using `mkShell` for development. I'd suggest using that workflow instead.
