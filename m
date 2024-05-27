From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] hareHook: init
Date: Mon, 27 May 2024 17:01:53 +0000
Message-ID: <295155.c2133837371@nixpkgs.nixlore.dev>
In-Reply-To: <295155@nixpkgs.nixlore.dev>
References: <295155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295155#issuecomment-2133837371
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [86ae868](https://github.com/NixOS/nixpkgs/commit/86ae868f0340a571696bb3f9dd6b2fa5153261d2) seems to unset HARECACHE without adding hareHook, is this intentional?

That was a mistake: I've rebased and moved the removal of the `preBuild` phase to when `hareHook` is added to `nativeBuildInputs`.
