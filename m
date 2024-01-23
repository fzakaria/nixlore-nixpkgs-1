From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools.wrapAppImage: preserve pname and version
Date: Tue, 23 Jan 2024 10:43:12 +0000
Message-ID: <280492.c1905769951@nixpkgs.nixlore.dev>
In-Reply-To: <280492@nixpkgs.nixlore.dev>
References: <280492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280492#issuecomment-1905769951
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this PR overlap with #271071?

ah, indeed, did not saw that PR. Yes, it does the same thing, except my PR preserve nix API (but still need removing of `mv $out/bin/${pname}-${version} $out/bin/${pname}` and such). 

Can be closed if #271071 is going to be merged.
