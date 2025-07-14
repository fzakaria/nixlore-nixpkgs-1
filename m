From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.vllm: 0.8.3 -> 0.9.0.1
Date: Mon, 14 Jul 2025 23:56:27 +0000
Message-ID: <414949.c3071368124@nixpkgs.nixlore.dev>
In-Reply-To: <414949@nixpkgs.nixlore.dev>
References: <414949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414949#issuecomment-3071368124
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stumbled across this, wondering why the `intel-openmp` and `intel_extension_for_pytorch` were patched out? They're attempted to be imported upon e.g. `vllm serve` when running CPU-only on my machine, causing a crash since it's not installed
