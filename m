From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.meta.licensesSpdx: mapping from SPDX ID to compatible licenses
Date: Sat, 24 Aug 2024 22:53:00 +0000
Message-ID: <333953.c2308564615@nixpkgs.nixlore.dev>
In-Reply-To: <333953@nixpkgs.nixlore.dev>
References: <333953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333953#issuecomment-2308564615
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if it's worth exposing `licensesSpdxLowercase`, but ... probably not!

This reminds me that we deliberately eliminate case differences during SPDX ID matching in `getLicensesFromSpdxIdOr`.

A function like `getLicensesFromSpdxIdOr` seems to be a more flexible and elegant solution than the exposure of `spdxIdLowercase` or something like that.
