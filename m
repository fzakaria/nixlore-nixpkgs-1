From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Tue, 16 Apr 2024 19:21:29 +0000
Message-ID: <290979.c2059776747@nixpkgs.nixlore.dev>
In-Reply-To: <290979@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#issuecomment-2059776747
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased this. I would like to include this for NixOS 24.05 (https://github.com/NixOS/nixpkgs/issues/303285). I think removing `cdi.static` and `cdi.dynamic` attributes that were included in fd464f0543b9b5370b1b3c165462e9f988d038bb and 8ba61ebb8acb51bf3d249a10a4671c5aaec7d91d is a better balance than doing the strict separation of `cdi.static` and `cdi.dynamic` for NixOS.
