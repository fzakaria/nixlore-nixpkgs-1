From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimobiledevice: 1.3.0-date=2023-04-30 -> 1.3.0-unstable-2024-05-20, libimobiledevice-glue: 1.2.0 -> 1.3.0
Date: Wed, 19 Jun 2024 16:46:37 +0000
Message-ID: <320999.c2179115519@nixpkgs.nixlore.dev>
In-Reply-To: <320999@nixpkgs.nixlore.dev>
References: <320999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320999#issuecomment-2179115519
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg build

**I think**, you need to specify the packages that you want to be built. If there is downstream packages that you want to be built, you have to specify it too.

Instructions at:

https://github.com/NixOS/ofborg?tab=readme-ov-file#ofborg
