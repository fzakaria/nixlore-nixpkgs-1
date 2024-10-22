From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] cargo,clippy,rustc,rustfmt: 1.81.0 -> 1.82.0
Date: Tue, 22 Oct 2024 20:35:47 +0000
Message-ID: <349348.c2430212568@nixpkgs.nixlore.dev>
In-Reply-To: <349348@nixpkgs.nixlore.dev>
References: <349348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349348#issuecomment-2430212568
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference: this broke building rustc on riscv64-linux. The problem as discussed in https://github.com/rust-lang/rust/issues/129268 seems to be that the 1.81.0 bootstrap version cannot build the 1.82.0 compiler.
