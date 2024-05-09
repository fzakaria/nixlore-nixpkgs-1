From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.biopython: patch SeqXMLIO parser, refactor
Date: Thu, 09 May 2024 23:44:46 +0000
Message-ID: <310411.r2049007427@nixpkgs.nixlore.dev>
In-Reply-To: <310411@nixpkgs.nixlore.dev>
References: <310411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310411#pullrequestreview-2049007427
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice find! Change looks good. minor nits on patch. could copy bellow diff and just exclude first chunk tho
https://github.com/biopython/biopython/commit/3f9bda7ef44f533dadbaa0de29ac21929bc0b2f1.diff

`python3Packages` will not trigger `ofborg` builds, so python commits should be named `python311Packages.biopython: xxx`.

Reviewed-by: ghost <ghost@users.noreply.github.com>
