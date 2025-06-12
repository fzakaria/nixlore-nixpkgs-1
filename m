From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] z3: build with cmake, 4.15.0 -> 4.15.1
Date: Thu, 12 Jun 2025 20:48:50 +0000
Message-ID: <415966.c2968117182@nixpkgs.nixlore.dev>
In-Reply-To: <415966@nixpkgs.nixlore.dev>
References: <415966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415966#issuecomment-2968117182
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect oom because `deal` was one of the things that built on my system when i was testing the py changes of this. If the failure here is anything except oom on anything except `copilot-verifier` then something is actually wrong... Running my own full x86_64 build now just to make sure.
