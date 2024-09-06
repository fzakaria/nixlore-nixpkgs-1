From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python312Packages.boto3-stubs: 1.34.160 -> 1.34.161, python312Packages.botocore-stubs: 1.34.160 -> 1.34.161
Date: Fri, 06 Sep 2024 16:14:03 +0000
Message-ID: <334781.c2334393934@nixpkgs.nixlore.dev>
In-Reply-To: <334781@nixpkgs.nixlore.dev>
References: <334781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334781#issuecomment-2334393934
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As above, my test environment is kinda wonky so I ran all failed ones individually (on NixOS x86_64-linux).

- browsr failed broken on hydra
- home-assistant-component-tests.fronius failed broken on hydra
- home-assistant-component-tests.google_generative_ai_conversation failed depends on fronius
- home-assistant-component-tests.sql broken on hydra
- python311Packages.private-gpt failed
- python31{1,2}Packages.vllm failed broken on hydra
- ~python311Packages.bucketstore~

All other build failures listed https://github.com/NixOS/nixpkgs/pull/334781#issuecomment-2312378847 builds fine.

So I guess okay?

Oops, I didn't try to build bucketstore on latest, it builds (as PR got merged and new version is released)!
