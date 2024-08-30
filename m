From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: Do not hardcode test suite path
Date: Fri, 30 Aug 2024 09:10:44 +0000
Message-ID: <336889.c2320593328@nixpkgs.nixlore.dev>
In-Reply-To: <336889@nixpkgs.nixlore.dev>
References: <336889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336889#issuecomment-2320593328
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found something very strange when this patch is applied.

1. I build postgis package with this patch on my local computer
2. Upload it to my Cachix cache
3. Run the same build command on GitHub CI and Nix will ignore cache and will try to build it again

This doesn't happen with any other package and doesn't happen without this patch.

Any ideas @9999years ?
