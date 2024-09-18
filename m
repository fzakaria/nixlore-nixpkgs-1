From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.9.0 -> 0.9.2
Date: Wed, 18 Sep 2024 20:26:35 +0000
Message-ID: <342231.c2359343148@nixpkgs.nixlore.dev>
In-Reply-To: <342231@nixpkgs.nixlore.dev>
References: <342231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342231#issuecomment-2359343148
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As I said, the package currently doesn't evaluate because torchWithRocm is marked as broken.
However, I haven't noticed any rocm-related failure when removing torch from nativeCheckInputs

Well that rather means we can't test what effects any rocm changes might have, so maybe we should've abstained from rocm-related refactorings, but I guess we figure it out when we unbreak torch and start unbreaking tinygrad-rocm
