From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocfft: fix build
Date: Mon, 22 Apr 2024 18:48:18 +0000
Message-ID: <305664.c2070626492@nixpkgs.nixlore.dev>
In-Reply-To: <305664@nixpkgs.nixlore.dev>
References: <305664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305664#issuecomment-2070626492
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. :+1: 

I would run `nixpkgs-review` on this if it also fixed ROCm 5.7.

Do you happen to know if this fix will break the build again once the CMake version update is actually merged?

If not, I think this might be a reasonable fix, otherwise I don't know.

I think we also have to weigh this against other possible fixes like https://github.com/NixOS/nixpkgs/issues/305641#issuecomment-2070604266.
