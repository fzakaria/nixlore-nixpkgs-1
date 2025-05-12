From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ferretdb: 1.24.0 -> 2.2.0, init intelrdfpmathlib, init documentdb-ferretdb
Date: Mon, 12 May 2025 07:14:30 +0000
Message-ID: <395216.c2871171803@nixpkgs.nixlore.dev>
In-Reply-To: <395216@nixpkgs.nixlore.dev>
References: <395216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395216#issuecomment-2871171803
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to make transparent that the FerretDB authors have [asked](https://github.com/NixOS/nixpkgs/pull/288493#issuecomment-2260904161) [again](https://github.com/FerretDB/FerretDB/discussions/5137#discussioncomment-13113284) to enable telemetry by default. My personal opinion is that enabled-by-default tracking is a huge anti-feature, and nixpkgs as a distribution should protect its users from this anti-feature.

Since we are not getting any help from FerretDB Inc employees to get this working, I'd like some help from the nixpkgs maintainers @dit7ya  @noisersup  @JulienMalka
