From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Sun, 13 Oct 2024 08:35:32 +0000
Message-ID: <347724.c2408884179@nixpkgs.nixlore.dev>
In-Reply-To: <347724@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#issuecomment-2408884179
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Edit(jtojnar)**: It has been approved: https://groups.google.com/g/spatialite-users/c/FLBqJNIDkNQ

So, does that mean we could merge this in good conscience? What about the broken packages here 

> Result of `nixpkgs-review pr 347724` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 8 packages marked as broken and skipped:
> 11 packages failed to build:
> * python311Packages.cartopy
> * python311Packages.cartopy.dist
> * python311Packages.python-mapnik
> * python311Packages.python-mapnik.dist
> * python312Packages.cartopy
> * python312Packages.cartopy.dist
> * python312Packages.python-mapnik
> * python312Packages.python-mapnik.dist
> * pytrainer
> * pytrainer.dist
> * t-rex
