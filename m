From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars: allow exemptions
Date: Wed, 20 Nov 2024 15:37:38 +0000
Message-ID: <357395.c2488916337@nixpkgs.nixlore.dev>
In-Reply-To: <357395@nixpkgs.nixlore.dev>
References: <357395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357395#issuecomment-2488916337
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My one remaining counterproposal is just `replaceVarsWith { ignore = ["out"]; } { … }`, which avoids all in‐band signalling. I would be fine with both `null` and that.

Me too. I was on deck to build it before Revenge of the Work Schedule dismayed my efforts. The day may yet come, it's just not now.
