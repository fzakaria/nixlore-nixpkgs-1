From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr2: 1.2.12 -> 1.2.13
Date: Wed, 31 Jul 2024 14:58:00 +0000
Message-ID: <330734.r2210428438@nixpkgs.nixlore.dev>
In-Reply-To: <330734@nixpkgs.nixlore.dev>
References: <330734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330734#pullrequestreview-2210428438
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> After looking on the code for quite a while i dont really understand why we have that custom patch at all, as there is already a direct way for defining the output directories.

Agreed. It's nicer to do the autoconf part here on our own anyways, so :+1:

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
