From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/application/graphics: use callPackage
Date: Wed, 14 May 2025 18:35:10 +0000
Message-ID: <406042.r2841129495@nixpkgs.nixlore.dev>
In-Reply-To: <406042@nixpkgs.nixlore.dev>
References: <406042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406042#pullrequestreview-2841129495
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looked through all the packages that were rebuilt.
In most cases the rebuild could have been avoided if the `wrapQtAppsHook` was added as the last item.
Let's not worry about those.

There were cases where originally they also specified `wrapQtAppsHook` manually, which essentially meant that it was specified 2 times.
Those are fine as well.

I only found 1 change that needs improvement, see below.
