From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwjs, nwjs084: added versioning for the nwjs package
Date: Mon, 27 May 2024 14:18:46 +0000
Message-ID: <310809.c2133581666@nixpkgs.nixlore.dev>
In-Reply-To: <310809@nixpkgs.nixlore.dev>
References: <310809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310809#issuecomment-2133581666
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally wouldn't use all-packages for the hashes. nwjs could be migrated to by-name and finalAttrs, and the nwjs084 package could then simply just use overrideAttrs to set version 0.84.0 and the old hashes. It needs to be by-name anyway per CI.
