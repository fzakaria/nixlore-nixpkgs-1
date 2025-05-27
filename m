From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamb: Install additional files
Date: Tue, 27 May 2025 01:51:07 +0000
Message-ID: <411113.c2910886332@nixpkgs.nixlore.dev>
In-Reply-To: <411113@nixpkgs.nixlore.dev>
References: <411113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411113#issuecomment-2910886332
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone know how we could update it without a new upstream release/tag?

You can fetch `https://github.com/ulyssa/iamb/pull/386.patch`, add it to `cargoPatches` (and `patches`? can't remember), and update cargoHash.
