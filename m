From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix Xf86videointel driver immediate crash on NixOS (Mesa Patch Backport)
Date: Thu, 27 Feb 2025 06:46:55 +0000
Message-ID: <378393.c2687056221@nixpkgs.nixlore.dev>
In-Reply-To: <378393@nixpkgs.nixlore.dev>
References: <378393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378393#issuecomment-2687056221
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I manually tested the patch and this will also fix the X crash experienced in VMware guest: https://github.com/NixOS/nixpkgs/issues/282155 and makes it possible to use VMware with 3D acceleration again. Thank you all for fixing this!
