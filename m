From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins: update on 2024-09-11
Date: Thu, 12 Sep 2024 08:30:13 +0000
Message-ID: <341146.c2345612719@nixpkgs.nixlore.dev>
In-Reply-To: <341146@nixpkgs.nixlore.dev>
References: <341146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341146#issuecomment-2345612719
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You mean, build multiple versions in parallel?

Yes, building them sequentially works fine.

> Shouldn't nix sandbox fix this?

It should. The darwin sandbox does not always behave the same as the linux one.

I was able to build `luajitPackages.sqlite`  just fine on `aarch64-darwin`, so no worry !
