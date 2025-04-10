From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kuzu, python3Packages.kuzu: init at 0.9.0
Date: Thu, 10 Apr 2025 19:25:46 +0000
Message-ID: <386879.r2758111922@nixpkgs.nixlore.dev>
In-Reply-To: <386879@nixpkgs.nixlore.dev>
References: <386879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386879#pullrequestreview-2758111922
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

You _could_ add a [`versionCheckHook`](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) here, to make at least some test that the binary is working as intended. Other than that it looks good to me, and everything compiled on my `x86_64-linux` machine.

Reviewed-by: antonmosich <antonmosich@users.noreply.github.com>
