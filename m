From: "dsalwasser" <dsalwasser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaminpar: init at 3.5.1
Date: Tue, 01 Apr 2025 12:29:22 +0000
Message-ID: <394871.c2769199297@nixpkgs.nixlore.dev>
In-Reply-To: <394871@nixpkgs.nixlore.dev>
References: <394871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394871#issuecomment-2769199297
X-GitHub-Login: dsalwasser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I have added `mpiCheckPhaseHook` to `nativeCheckInputs` and enabled `__darwinAllowLocalNetworking`. This should resolve the failing tests on aarch64-linux and aarch64-darwin, respectively.
