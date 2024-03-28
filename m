From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Utility suggestion: fetchPatchFromGitHub
Date: Thu, 28 Mar 2024 23:07:50 +0000
Message-ID: <299393.c2026292139@nixpkgs.nixlore.dev>
In-Reply-To: <299393@nixpkgs.nixlore.dev>
References: <299393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299393#issuecomment-2026292139
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we should give names to those functions in the following fashion:

- low level: `fetch<object>`
  - `fetchurl  fetchzip  fetchbzr  fetchpatch`
- high level: `fetch<object>From<place>`
  - `fetchFromSavannah fetchFromGitLab`

In this case `fetchDebianPatch` should be called `fetchPatchFromDebian`

But it's a little too late to retcon this.  The best we can possiblly do is to create `fetchPatchFromDebian` later.
