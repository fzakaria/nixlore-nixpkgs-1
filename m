From: "GnRlLeclerc" <GnRlLeclerc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.triton-bin (nixpkgs-unstable)
Date: Sun, 27 Oct 2024 18:43:38 +0000
Message-ID: <351717.c2440132924@nixpkgs.nixlore.dev>
In-Reply-To: <351717@nixpkgs.nixlore.dev>
References: <351717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351717#issuecomment-2440132924
X-GitHub-Login: GnRlLeclerc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit c5eb288cc7c4ef49f10edf4a393b61c8d57dbf18 by @DerDennisOP seems to be the culprit, perhaps the new remote triton sources do not have the same folder structure, hence why the `postFixup` commands fail
