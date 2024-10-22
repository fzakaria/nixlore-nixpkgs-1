From: "workingjubilee" <workingjubilee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] cargo,clippy,rustc,rustfmt: 1.81.0 -> 1.82.0
Date: Tue, 22 Oct 2024 22:50:12 +0000
Message-ID: <349348.c2430458283@nixpkgs.nixlore.dev>
In-Reply-To: <349348@nixpkgs.nixlore.dev>
References: <349348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349348#issuecomment-2430458283
X-GitHub-Login: workingjubilee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently don't build our distributed RV64 host toolchain using our prior RV64 host toolchain, but rather we cross-build from an x86_64 host.
