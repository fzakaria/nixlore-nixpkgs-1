From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove all empty lambda formals
Date: Fri, 26 Apr 2024 11:43:38 +0000
Message-ID: <306955.c2079224854@nixpkgs.nixlore.dev>
In-Reply-To: <306955@nixpkgs.nixlore.dev>
References: <306955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306955#issuecomment-2079224854
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There may be some value to removing trailing commas from single line patterns still, e.g. `{ a, b, }` to `{ a, b }`, but those are much rarer and I'm pretty sure nixfmt will handle that.
