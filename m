From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Mon, 15 Sep 2025 21:56:02 +0000
Message-ID: <421125.c3294087419@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3294087419
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * the comments referencing the spec are no longer useful, because the spec doc was moved in [package-url/purl-spec#657](https://github.com/package-url/purl-spec/issues/657). It might make sense to update them, and maybe make them perma-links.

will do now

> * this also seems to not be quite complete. E.g. we import all of hackage, it'd make sense to then also support the hackage purls? Is the plan to add support for those later?

there is no plan for v1, it may get added for v2. the initial goal is to gather experience with stuff I understand and where my company really work with
