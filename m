From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cudaPackages: drop some runfile dependencies and fix a few builds
Date: Mon, 04 Dec 2023 17:41:16 +0000
Message-ID: <272063.c1839152064@nixpkgs.nixlore.dev>
In-Reply-To: <272063@nixpkgs.nixlore.dev>
References: <272063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272063#issuecomment-1839152064
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh it really does still use cuda10. Give me a moment

Note that this is only an issue until we've merged https://github.com/NixOS/nixpkgs/blob/874916d667e60009055cf36c7d550b85e5008a48/pkgs/development/compilers/cudatoolkit/hooks/setup-cuda-hook.sh#L102-L113 (just noticed a typo there, will fix)
