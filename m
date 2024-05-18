From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.dask: 2024.5.0 -> 2024.5.1
Date: Sat, 18 May 2024 11:57:06 +0000
Message-ID: <312515.c2118799288@nixpkgs.nixlore.dev>
In-Reply-To: <312515@nixpkgs.nixlore.dev>
References: <312515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312515#issuecomment-2118799288
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The numerous failures on `aarch64-darwin` are caused by `python311Packages.pillow-heif` not building. But this is also the case on `master` unfortunately. cc @dali99
