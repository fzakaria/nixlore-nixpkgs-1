From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.llama-cpp-python: init at 0.3.1
Date: Wed, 23 Oct 2024 18:23:14 +0000
Message-ID: <349657.c2433088267@nixpkgs.nixlore.dev>
In-Reply-To: <349657@nixpkgs.nixlore.dev>
References: <349657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349657#issuecomment-2433088267
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the work !
> 
> Can you explain the motivations behind switching to the bundled version of llama-cpp ?
> 
> The package looks much simpler than the previous version that used patches on llama-cpp, but lacks support for other back-ends (OpenCL, ROCm).

I am not the author but the code refers to the llama.cpp's subdirectories which are not included in nixpkg.llama-cpp. For instance https://github.com/abetlen/llama-cpp-python/blob/7403e002b8e033c0a34e93fba2b311e2118487fe/CMakeLists.txt#L110.
