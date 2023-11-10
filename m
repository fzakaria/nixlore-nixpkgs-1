From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Fri, 10 Nov 2023 16:02:36 +0000
Message-ID: <263048.c1806005446@nixpkgs.nixlore.dev>
In-Reply-To: <263048@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#issuecomment-1806005446
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, how about having a PR that make this

https://github.com/NixOS/nixpkgs/blob/f533a7618fb2388db0ca9d62e7786100fde3511f/pkgs/development/python-modules/torch/default.nix#L358-L361

conditional again for platforms where `openai-triton` is not available or broken, or simply restore the following lines?

https://github.com/NixOS/nixpkgs/blob/47f07caec979e8986380fca526be8f3aa628dc8b/pkgs/development/python-modules/torch/default.nix#L361-L368
