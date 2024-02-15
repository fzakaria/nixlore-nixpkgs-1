From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: add support for Vulkan backend
Date: Thu, 15 Feb 2024 16:30:42 +0000
Message-ID: <287554.c1946505050@nixpkgs.nixlore.dev>
In-Reply-To: <287554@nixpkgs.nixlore.dev>
References: <287554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287554#issuecomment-1946505050
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd wait to land this until [ggerganov/llama.cpp#5311](https://github.com/ggerganov/llama.cpp/pull/5311) lands, so that there aren't the awkward darwin checks.

I don´t mind either way.

The one thing that's not properly marked as broken right now are Darwin builds on ARM with `.override =  { useVulkan = true; } `.

Darwin on Intel is marked as broken in any case, but someone could also check if that actually starts working after Mac support is merged upstream and we change the package to make `vulkanSupport=true` the default in that case already.

I will not do either of those things myself since I don´t have any Macs at home.
