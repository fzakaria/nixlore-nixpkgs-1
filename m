From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport 24.11] teleport_17: 17.4.2 -> 17.4.5; teleport_16: 16.5.0 -> 16.5.3; teleport_15: 15.4.30 -> 15.4.33
Date: Thu, 24 Apr 2025 09:13:48 +0000
Message-ID: <401346.c2826923246@nixpkgs.nixlore.dev>
In-Reply-To: <401346@nixpkgs.nixlore.dev>
References: <401346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401346#issuecomment-2826923246
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-darwin build stills fails with the same error. I think this will not work again for 24.11.

The aarch64-darwin build fails due to nodejs_20 currently failing in 24.11. #400290 is merged but landed in `staging-24.11`. I am unsure on how to proceed as merging this will break teleport for aarch64-darwin until this 24.11 staging cycle ends.
