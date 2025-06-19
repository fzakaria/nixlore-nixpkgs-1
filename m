From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.babelfont: 3.1.2 -> 3.1.3
Date: Thu, 19 Jun 2025 23:20:27 +0000
Message-ID: <418213.c2989368833@nixpkgs.nixlore.dev>
In-Reply-To: <418213@nixpkgs.nixlore.dev>
References: <418213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418213#issuecomment-2989368833
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/simoncozens/babelfont/releases/tag/v3.1.3

Release notes just say:
> Add basic support for Glyphr Studio 2 (.gs2) files

This also bumps the requirement on vfblib to `vfbLib >=0.9.0` and seems to include some corresponding fixes... which is probably good because we already have vfblib 0.9.4 in nixpkgs.
