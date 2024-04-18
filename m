From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libpng is missing static library
Date: Thu, 18 Apr 2024 07:30:33 +0000
Message-ID: <304996.c2063208491@nixpkgs.nixlore.dev>
In-Reply-To: <304996@nixpkgs.nixlore.dev>
References: <304996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304996#issuecomment-2063208491
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not of the opinion that a single build should have both static and dynamic in the outputs.  I think it should be separate, e.g. like we have `pkgsStatic.libpng` (but you may want a different combination).  I rarely use static stuff myself, so my experience is lower, too.
