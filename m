From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: allow settting goModulesDrv
Date: Mon, 09 Dec 2024 16:38:42 +0000
Message-ID: <363617.c2528637624@nixpkgs.nixlore.dev>
In-Reply-To: <363617@nixpkgs.nixlore.dev>
References: <363617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363617#issuecomment-2528637624
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding such a use case, how about overriding `goModules` (and perhaps `vendorHash` and related attributes) with `overrideAttrs`?

Update: it makes sense to provide a mechanism to reverse the dependency between `goModules` and attributes like `vendorHash`, `deleteVendor`, etc., but the current PR doesn't seem to cover this part.
