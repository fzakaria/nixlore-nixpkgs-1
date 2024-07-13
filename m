From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal 3.8.4
Date: Sat, 13 Jul 2024 07:34:22 +0000
Message-ID: <302137.c2226808550@nixpkgs.nixlore.dev>
In-Reply-To: <302137@nixpkgs.nixlore.dev>
References: <302137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302137#issuecomment-2226808550
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checking [Hydra jobs for gdal in master](https://hydra.nixos.org/job/nixpkgs/trunk/gdal.x86_64-linux/all) and it seems that build failures (caused by flaky tests) are not that often.
