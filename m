From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Mon, 09 Sep 2024 09:04:47 +0000
Message-ID: <338264.c2337550462@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2337550462
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only noticeable difference is the granularity. The vendor dir is one huge FOD, whereas a large number of fetchurl derivations could be partially reused by different Bazel versions and even packages built with Bazel in nixpkgs.

Wouldn't that require IFD, though? Or are you referring to out-of-nixpkgs uses? (for which the improved caching mentioned in your last sentence wouldn't apply then, mostly)
