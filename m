From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.stem: 1.8.2 -> 1.8.3-unstable-2024-02-11
Date: Mon, 12 Feb 2024 06:25:59 +0000
Message-ID: <288213.r1874600944@nixpkgs.nixlore.dev>
In-Reply-To: <288213@nixpkgs.nixlore.dev>
References: <288213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288213#pullrequestreview-1874600944
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! Still running `nixpkgs-review`, will report back later!
So far I have noticed that some packages are seemingly failing for unrelated reasons, but all of them were already failing before this patch.
- `python3.12-stem` for python3.12 problems
- `python3.11-certomancer` for some other problems

Reviewed-by: bryango <bryango@users.noreply.github.com>
