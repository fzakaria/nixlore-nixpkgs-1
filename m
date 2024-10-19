From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: haskellPackages.unordered-containers checks are freezing
Date: Sat, 19 Oct 2024 05:13:40 +0000
Message-ID: <349053.c2423575933@nixpkgs.nixlore.dev>
In-Reply-To: <349053@nixpkgs.nixlore.dev>
References: <349053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349053#issuecomment-2423575933
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had this issue for a while due to wanting to run the i686 version of `etlegacy`, which mysteriously pulls in haskell/unordered-containers.

I was using an overlay with `doCheck = false` but that's no longer working, as now the entirety of haskell seems to require compilation, and the `hackage-security` tests are failing on my system.
