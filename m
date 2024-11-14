From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init buildNimSbom, update nim_lk, init preserves-nim
Date: Thu, 14 Nov 2024 12:32:56 +0000
Message-ID: <355877.c2476240532@nixpkgs.nixlore.dev>
In-Reply-To: <355877@nixpkgs.nixlore.dev>
References: <355877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355877#issuecomment-2476240532
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I should swap `buildNimSbom {…} ./sbom.json` for `buildNimSbom ./sbom.json {…}`.
