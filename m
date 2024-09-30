From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessive CPU/Memory utilization evaluating cross-compiled packages causing OOMs during evaluation
Date: Mon, 30 Sep 2024 15:54:16 +0000
Message-ID: <338231.c2383583596@nixpkgs.nixlore.dev>
In-Reply-To: <338231@nixpkgs.nixlore.dev>
References: <338231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338231#issuecomment-2383583596
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The cause is the override function introduced in #169475. Bypassing it makes cross evals of python apps much cheaper.
> 
> Ah this is the culprit! Applying the patch fixes the unsolved mystery of evaluation failures plaguing my hydra for an entire year and counting.

But doesn't that break cross?
