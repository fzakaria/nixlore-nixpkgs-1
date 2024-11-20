From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars: allow exemptions
Date: Wed, 20 Nov 2024 19:00:43 +0000
Message-ID: <357395.c2489336260@nixpkgs.nixlore.dev>
In-Reply-To: <357395@nixpkgs.nixlore.dev>
References: <357395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357395#issuecomment-2489336260
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd leave that for a future improvement once it becomes necessary.

FWIW, I don‘t think that will be possible: avoiding the pitfalls of `null` would involve rejecting it, which would be a breaking change, which is not really something we can do for infrastructure like this. So we do have to decide on whether want a sentinel value or not now. I am fine with either choice; I lean slightly towards out‐of‐band signalling as being safer albeit clunkier, but I will defer to your judgement.
