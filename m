From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 2074 -> 2105
Date: Fri, 09 Feb 2024 17:51:26 +0000
Message-ID: <287359.c1936344702@nixpkgs.nixlore.dev>
In-Reply-To: <287359@nixpkgs.nixlore.dev>
References: <287359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287359#issuecomment-1936344702
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> llama-cpp has now an optional dependency on Vulkan-sdk, which improves the performance considerably, if available, could it be added as well? See https://github.com/ggerganov/llama.cpp?tab=readme-ov-file#vulkan

I have added Vulklan support to the flake that they maintain upstream here: https://github.com/ggerganov/llama.cpp/pull/5173

For now you could try using that until hopefully something lands in nixpkgs.
I will open an issue about adding support for other backends, since this PR is probably not a good place to discuss that.
