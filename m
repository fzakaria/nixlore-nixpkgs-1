From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor: support other registries
Date: Fri, 16 Oct 2026 17:40:17 +0000
Message-ID: <377558.c6221237884@nixpkgs.nixlore.dev>
In-Reply-To: <377558@nixpkgs.nixlore.dev>
References: <377558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377558#issuecomment-6221237884
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/399775 has been merged into staging, adding support for supporting fetching from different registries (that are present in the lockfile!).
If you just want to override the URL packages are downloaded from, without changing the lockfile, check out https://github.com/NixOS/nixpkgs/pull/551591
