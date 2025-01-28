From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use fetchCargoVendor for wasm-bindgen-cli
Date: Tue, 28 Jan 2025 19:43:00 +0000
Message-ID: <377534.r2579074904@nixpkgs.nixlore.dev>
In-Reply-To: <377534@nixpkgs.nixlore.dev>
References: <377534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377534#pullrequestreview-2579074904
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code looks good save for two nits. The new FOD hashes verify. I think the API is reasonable: it avoids the correctness issue of the old one, while not creating significantly more effort for users: using versions that are already in nixpkgs actually becomes easier (and there is slightly less duplication within nixpkgs too), bumps are pretty much the same effort as before (change the version and two hashes), and new out-of-tree users are not that bad either (a couple of lines more boilerplate, but with better discoverability).
