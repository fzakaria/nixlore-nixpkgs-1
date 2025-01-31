From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages.rocblas: fails to install
Date: Fri, 31 Jan 2025 17:43:52 +0000
Message-ID: <378311.c2627891760@nixpkgs.nixlore.dev>
In-Reply-To: <378311@nixpkgs.nixlore.dev>
References: <378311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378311#issuecomment-2627891760
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using flakes, you can switch from the `nixos-unstable` branch to `master` for the nixpkgs input, which will mean that you will have to rebuild a lot more stuff on your own machine, because the cache is not ready yet, but the fix will already be in.

Without flakes, I have no idea.
