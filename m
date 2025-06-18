From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Wed, 18 Jun 2025 19:37:02 +0000
Message-ID: <417811.c2985478248@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2985478248
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for building on Darwin! I only have x86_64-linux machines... I need to get around to setting up the GitHub action that runs nixpkgs-review on all platforms!
> 
> Back on topic... Is there an easy way to tell the tests to run sequentially? E.g. some pytest flag? This _looks_ like a concurrency issue.

It's a known issue where `nixpkgs-review` builds python 3.12 and python3.13 releases in parallel. There's no easy fix other than disabling the test.
