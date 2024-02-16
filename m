From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama,llama-cpp: update ollama and fix llama-cpp shared libs on darwin
Date: Fri, 16 Feb 2024 03:29:16 +0000
Message-ID: <289165.c1947701688@nixpkgs.nixlore.dev>
In-Reply-To: <289165@nixpkgs.nixlore.dev>
References: <289165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289165#issuecomment-1947701688
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you know why `darwin.apple_sdk.frameworks.MetalPerformanceShaders` is [detected as undefined](https://gist.github.com/GrahamcOfBorg/31199d1715f18371916b6e0846f5fe1a#file-output-path-comparison-L154) by ofborg, and how to fix it? i'm having the same problem on my pull request
