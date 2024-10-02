From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.chromadb: 0.5.7 -> 0.5.11
Date: Wed, 02 Oct 2024 16:03:16 +0000
Message-ID: <345372.c2389050128@nixpkgs.nixlore.dev>
In-Reply-To: <345372@nixpkgs.nixlore.dev>
References: <345372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345372#issuecomment-2389050128
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Uff, more failing tests

~~This error is a side-effect of the async test not being called properly (fixed by the PR).~~

Well, nuts. Uff, as you say. Fixing the async test made this work yesterday but it's failing again today. (It also worked in the nixpkgs-review last night). I will need to dig more deeply.
