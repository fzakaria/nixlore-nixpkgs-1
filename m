From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Thu, 20 Jun 2024 01:35:41 +0000
Message-ID: <289684.c2179658916@nixpkgs.nixlore.dev>
In-Reply-To: <289684@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#issuecomment-2179658916
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Schweber You could just override `speechd` to `pkgs.empty`, it is optional.
