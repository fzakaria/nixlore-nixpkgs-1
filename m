From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wayland (with environment.noXlibs)
Date: Mon, 16 Sep 2024 08:58:10 +0000
Message-ID: <328397.c2352354034@nixpkgs.nixlore.dev>
In-Reply-To: <328397@nixpkgs.nixlore.dev>
References: <328397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328397#issuecomment-2352354034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, thats on purpose and won't be fixed. If you require wayland to be built, then noXlibs is not for you. Packages that require wayland need an overlay to have the optional dependency be removed. If it cannot be removed, the package is incompatible with noXlibs.
