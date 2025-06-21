From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {python313Packages.pyliblo,raysession}: drop
Date: Sat, 21 Jun 2025 18:05:04 +0000
Message-ID: <418499.c2993702102@nixpkgs.nixlore.dev>
In-Reply-To: <418499@nixpkgs.nixlore.dev>
References: <418499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418499#issuecomment-2993702102
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created 2 branches: one is for porting to the pyliblo3 fork and one for pinning raysession to python312Packages.

https://github.com/ArchercatNEO/nixpkgs/tree/pylib-port
https://github.com/ArchercatNEO/nixpkgs/tree/raysession-pin

The one with only the raysession pin compiles successfully and opens but I don't have JACK running so I didn't test beyond that. However, I don't have any of pyliblo, carla or raysession installed and the pyliblo build failure still caused my rebuild to fail somehow which leads me to believe that even if no app in nixpkgs explicitly uses `python313Packages.liblo` we should still ensure it actually builds which is what the other branch is for.

Please tell me if any of these work for you because my primary goal is still to solve the `python313Packages.liblo` build failure even if it seems to not matter to you. Even if none of these branches seem good could you at least explain why we aren't trying to fix the `python313Packages.liblo` build fauilure? 

If they seem alright I can set up PRs however is needed.
