From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.azure-ai-vision-imageanalysis: 1.0.0b3 -> 34.2.0
Date: Fri, 21 Mar 2025 21:39:42 +0000
Message-ID: <391595.c2744498170@nixpkgs.nixlore.dev>
In-Reply-To: <391595@nixpkgs.nixlore.dev>
References: <391595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391595#issuecomment-2744498170
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a dependency of another package when shipped, and it slipped through the review, which is not great :disappointed: 

```nix
description = "Provides AI algorithms for processing images";
hompage = "https://github.com/Azure/azure-sdk-for-python/tree/main/sdk/vision/azure-ai-vision-imageanalysis";
```
