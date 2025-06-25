From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.anthropic: 0.52.2 -> 0.55.0
Date: Wed, 25 Jun 2025 21:04:03 +0000
Message-ID: <416751.c3006143342@nixpkgs.nixlore.dev>
In-Reply-To: <416751@nixpkgs.nixlore.dev>
References: <416751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416751#issuecomment-3006143342
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 416751` Commit: `c398bc61d424ad33648b920f22be76f047675579`
> 
> ### `x86_64-linux`
> ❌ 4 packages failed to build:
> ✅ 214 packages built:

Test failure upstream of `newelle`: `python313Packages.lxml-html-clean` has three comparisons with magic strings that are failing. https://github.com/fedora-python/lxml_html_clean/issues/24
