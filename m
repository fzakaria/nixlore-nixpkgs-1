From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.rasterio: 1.3.9 -> 4"
Date: Thu, 18 Jan 2024 10:45:26 +0000
Message-ID: <281747.c1898234519@nixpkgs.nixlore.dev>
In-Reply-To: <281747@nixpkgs.nixlore.dev>
References: <281747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281747#issuecomment-1898234519
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i assume that was automated, we should run  ./maintainers/scripts/update-python-libraries  and see if it updates it again, if so then we should add `passthru.skipBulkUpdate = true`
