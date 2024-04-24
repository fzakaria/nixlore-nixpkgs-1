From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocfft: fix build
Date: Wed, 24 Apr 2024 14:11:39 +0000
Message-ID: <305664.c2075049615@nixpkgs.nixlore.dev>
In-Reply-To: <305664@nixpkgs.nixlore.dev>
References: <305664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305664#issuecomment-2075049615
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the time to create this PR.

Since https://github.com/NixOS/nixpkgs/pull/306375 addresses both versions of ROCm, has a clean `nixpkgs-review` run and will for sure not break when the CMake update lands in master, I will close this PR in favor of that one.

If you disagree with this decision, please leave a comment or re-open this.
