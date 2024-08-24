From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.meta.licensesSpdx: mapping from SPDX ID to compatible licenses
Date: Sat, 24 Aug 2024 23:06:08 +0000
Message-ID: <333953.c2308567400@nixpkgs.nixlore.dev>
In-Reply-To: <333953@nixpkgs.nixlore.dev>
References: <333953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333953#issuecomment-2308567400
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A function like `getLicensesFromSpdxIdOr` seems to be a more flexible and elegant solution than the exposure of `spdxIdLowercase` or something like that.

Oh only just saw this now. I do wonder about that, because I'm now thinking that we could have a function like `lib.attrsets.{get,has}AttrCaseInsensitive`, which would be way more composable. The attribute set would have to be the first argument to enable it to be efficient though.
