From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soupault: remove references to ocaml
Date: Thu, 13 Feb 2025 03:49:39 +0000
Message-ID: <377940.c2655411611@nixpkgs.nixlore.dev>
In-Reply-To: <377940@nixpkgs.nixlore.dev>
References: <377940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377940#issuecomment-2655411611
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to understand the root cause.

@vbgl That was one of the reasons I opened up this PR. I wanted to make you aware since you seem to maintain the ocaml packaging. From reading the `buildDunePackage` implementation it was not obvious to me what causes this.
