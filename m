From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `image.repart` is not reproducible
Date: Thu, 08 Feb 2024 10:44:46 +0000
Message-ID: <286969.c1933805690@nixpkgs.nixlore.dev>
In-Reply-To: <286969@nixpkgs.nixlore.dev>
References: <286969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286969#issuecomment-1933805690
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It's still not reproducible

It may be due to VFAT timestamps. I'm currently working on a fix, which is pretty easy.
