From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gupnp-igd_1.2.0_=E2=86=92_1.6.0_(or_provide?= =?utf-8?q?_separated_package),_and_make_libnice_use_it?=
Date: Sun, 20 Apr 2025 07:08:51 +0000
Message-ID: <371265.c2817034618@nixpkgs.nixlore.dev>
In-Reply-To: <371265@nixpkgs.nixlore.dev>
References: <371265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371265#issuecomment-2817034618
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One potential problem: telepathy-qt depends on `telepathy-farstream` so we might have to rip out the telepathy integration in lomiri. That is fine by me, but does complicate things
