From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: correct heif-convert binary name
Date: Wed, 25 Sep 2024 05:41:01 +0000
Message-ID: <344347.c2373070683@nixpkgs.nixlore.dev>
In-Reply-To: <344347@nixpkgs.nixlore.dev>
References: <344347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344347#issuecomment-2373070683
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity: this broke with afe278a98d4d72ce6cd2a658701e520165f881d4 / https://github.com/NixOS/nixpkgs/pull/326431 and as per the [release notes](https://github.com/strukturag/libheif/releases/tag/v1.18.0) this is when `heif-convert` was renamed to `heif-dec`

For anyone running photoprism which might contain HEIC images (often created by iPhones), you may want to reindex all photos ingested by your instance since July 2024 once this lands and is deployed to your devices
