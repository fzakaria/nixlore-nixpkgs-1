From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: 0.138.0 -> 2.2.1
Date: Sun, 02 Mar 2025 20:40:39 +0000
Message-ID: <382472.c2692897563@nixpkgs.nixlore.dev>
In-Reply-To: <382472@nixpkgs.nixlore.dev>
References: <382472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382472#issuecomment-2692897563
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There could be some modernization, such as using `tag` instead of `rev` for `fetchFromGitHub`, and using the fixed-point arguments `(finalAttrs: { })` instead of `let pname = ...; version = ...; in buildRustPackage { inherit pname version; }`, but I think it's also okay to do them in separate PRs.
> 
> Do you prefer adding commits to address them, or merge as-is?

Let's merge as-is as to not delay further, but yes I think we can definitely make those improvements in the future 👍 

*Side-note*:
Is using `finalAttrs` now recommended/preferred over `let in / inherit`? Is there a tracking issue or documentation for it?
