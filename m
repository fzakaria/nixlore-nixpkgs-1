From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: fix cross compilation
Date: Wed, 27 Mar 2024 06:11:14 +0000
Message-ID: <299031.c2022036140@nixpkgs.nixlore.dev>
In-Reply-To: <299031@nixpkgs.nixlore.dev>
References: <299031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299031#issuecomment-2022036140
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please share details about this?
> 
> Your PR description is empty, and your commit message only reads `chromium: fix cross-compilation`.
> 
> Cross-compilation puts lots of additional strain on chromium, a derivation that is already in a rough shape and heavily struggling to keep up at all.
> 
> How did you test your change? Which architectures did you test? Did you test electron, which depends on this chromium derivation, at all?

Updated. Let me know if you need more information. I currently didn't test any other derivations because it seems unlikely to me that adding depsDepsBuild inputs will change anything about them. Let me know if you want to test something in particular, I have enough build resources for that.
