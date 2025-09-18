From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Thu, 18 Sep 2025 17:15:33 +0000
Message-ID: <421125.c3308639985@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3308639985
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's [the performance impact](https://github.com/NixOS/nixpkgs/actions/runs/17831089913/attempts/2#summary-50708142868) as measured by CI's eval.
> 
> Note that this is the mean results across the four Hydra platforms, so that's why there can be a fractional number of items added to lists, etc.
> 
> The biggest impact is no surprise: lots more attrsets.

@philiptaron rule of thumb: does this mean it is OK?
