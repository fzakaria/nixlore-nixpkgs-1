From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: fix building in 2025
Date: Mon, 06 Jan 2025 09:46:59 +0000
Message-ID: <370234.c2572745216@nixpkgs.nixlore.dev>
In-Reply-To: <370234@nixpkgs.nixlore.dev>
References: <370234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370234#issuecomment-2572745216
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 24.11 there's a different version of `beets`.  Even after resolving nixpkgs conflicts the patch won't apply when you do the build.  So the package will be broken now on 24.11.
