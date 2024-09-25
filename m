From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.yarl: 1.9.4 -> 1.13.1, python312Packages.aiohttp: 3.10.5 -> 3.10.7, python312Packages.aiohappyeyeballs: 2.3.6 -> 2.4.2
Date: Wed, 25 Sep 2024 00:24:12 +0000
Message-ID: <339112.c2372621694@nixpkgs.nixlore.dev>
In-Reply-To: <339112@nixpkgs.nixlore.dev>
References: <339112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339112#issuecomment-2372621694
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests of hass-nabucasa fail with
```
AttributeError: 'AiohttpClientMockResponse' object has no attribute '__aenter__'.
```
I opened https://github.com/NabuCasa/hass-nabucasa/issues/700.
