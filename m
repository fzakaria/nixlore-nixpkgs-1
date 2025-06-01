From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc14: 14.2.1.20250322 -> 14.3.0
Date: Sun, 01 Jun 2025 09:54:28 +0000
Message-ID: <410319.c2926922313@nixpkgs.nixlore.dev>
In-Reply-To: <410319@nixpkgs.nixlore.dev>
References: <410319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410319#issuecomment-2926922313
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unpleasant.  Reports say that ~1.8k jobs get blocked by that.  I'm not sure what's the best way; I guess in the worst case we can keep the previous gcc14 version for aarch64-darwin for now, but it would be ugly.
