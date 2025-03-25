From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: addAttrsToDerivation seems broken
Date: Tue, 25 Mar 2025 00:12:28 +0000
Message-ID: <306953.c2749702830@nixpkgs.nixlore.dev>
In-Reply-To: <306953@nixpkgs.nixlore.dev>
References: <306953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306953#issuecomment-2749702830
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is taken from the docs

Ah, I see. I read the comment too quickly. Well, we know exactly what the error is and what the solution needs to do; if you have time consider sending a PR updating `withCFlags` to account for derivations that set attribute outside `env`

>  `impureUseNativeOptimizations`

NB for people passing by: `-march=native` is virtually always a bad idea, just set the exact platform instead
