From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pocl: init at 6.0
Date: Wed, 03 Jul 2024 14:05:37 +0000
Message-ID: <261736.c2206195373@nixpkgs.nixlore.dev>
In-Reply-To: <261736@nixpkgs.nixlore.dev>
References: <261736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261736#issuecomment-2206195373
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Vulkan definitely shouldn't, FWIW. vulkan-loader is tiny and self-contained.

Yeah, I'm more concerned about the `clspv` dependency. Which reminds me, PoCL now supports SPIR-V kernels if spirv-tools and llvm-spirv-translator are available, lemme add those in real quick...
