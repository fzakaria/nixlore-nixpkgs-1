From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.rasterio: 1.3.9 -> 4"
Date: Thu, 18 Jan 2024 18:08:54 +0000
Message-ID: <281747.c1898974474@nixpkgs.nixlore.dev>
In-Reply-To: <281747@nixpkgs.nixlore.dev>
References: <281747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281747#issuecomment-1898974474
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > we should add `passthru.skipBulkUpdate = true`
> 
> Why was this not done??

I hope in fix in `update-python-libraries.py` rather then adding this in packages because of update script bugs. But I am of course happy to add it if update script can't/wouldn't be fixed.
