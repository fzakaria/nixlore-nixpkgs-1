From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv.mkDerivation: warn when overriding version without also overriding src
Date: Mon, 12 May 2025 21:01:21 +0000
Message-ID: <406535.c2874056541@nixpkgs.nixlore.dev>
In-Reply-To: <406535@nixpkgs.nixlore.dev>
References: <406535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406535#issuecomment-2874056541
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > this doesn't have any effect due to how most of our FODs are named.
> 
> Are there any packages that provide a hash arg that technically wouldn't require touching `src`?

Yes, see the most recent push. (I was in the process of fixing this case when you commented.)
