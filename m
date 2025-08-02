From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lixPackageSets.git: 2.94.0-pre-20250704_362bfd827f52 -> 2.94.0-pre-20250711_ae00b1298353
Date: Sat, 02 Aug 2025 11:25:26 +0000
Message-ID: <424775.c3146447212@nixpkgs.nixlore.dev>
In-Reply-To: <424775@nixpkgs.nixlore.dev>
References: <424775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424775#issuecomment-3146447212
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install checks now hard-depend on `aiohttp`, which runs into multiple cross issues related to Python and Rust. I am working on fixes, but it is going to take some time and possibly some of them have to go through staging. For this reason I have disabled install checks on cross now (this only really affects static but otherwise native builds, since for cross-architecture builds install checking is disabled for obvious reasons anyway).
