From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.jaxlib-bin` does not work with `cudaSupport` due to CUDA version mismatch
Date: Mon, 29 Jan 2024 23:21:32 +0000
Message-ID: <284861.c1915748170@nixpkgs.nixlore.dev>
In-Reply-To: <284861@nixpkgs.nixlore.dev>
References: <284861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284861#issuecomment-1915748170
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: this is a rediscovery of https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1909026617. I'll keep this open since the OP of https://github.com/NixOS/nixpkgs/issues/282184 was regarding jaxlibWithCuda, not jaxlib-bin.

Fix should follow the plan in https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1909104440, https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1910624571, and https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1910681083.
