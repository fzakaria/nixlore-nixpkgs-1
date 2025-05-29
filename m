From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc15: update patches for 15 version
Date: Thu, 29 May 2025 08:18:44 +0000
Message-ID: <411025.c2918673822@nixpkgs.nixlore.dev>
In-Reply-To: <411025@nixpkgs.nixlore.dev>
References: <411025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411025#issuecomment-2918673822
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra confirms that this fixes gcc15 and gfortran15 for x86_64-darwin:
https://hydra.nixos.org/eval/1815664?filter=15.x86_64-darwin#tabs-now-succeed
(gnat fails for x86_64-darwin for all versions and other gcc-derived builds seem linux-only)
