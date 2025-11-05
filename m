From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_5_4.perf
Date: Wed, 05 Nov 2025 06:08:19 +0000
Message-ID: <417935.c3489519768@nixpkgs.nixlore.dev>
In-Reply-To: <417935@nixpkgs.nixlore.dev>
References: <417935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417935#issuecomment-3489519768
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perf is not part of `linuxPackages` any more since https://github.com/NixOS/nixpkgs/pull/439229. Normal perf should work.
