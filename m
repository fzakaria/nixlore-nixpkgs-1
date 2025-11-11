From: "mr-bo-jangles" <mr-bo-jangles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing extra tools for Ark in Plasma 6
Date: Tue, 11 Nov 2025 17:57:27 +0000
Message-ID: <311240.c3518098111@nixpkgs.nixlore.dev>
In-Reply-To: <311240@nixpkgs.nixlore.dev>
References: <311240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311240#issuecomment-3518098111
X-GitHub-Login: mr-bo-jangles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately libarchive doesn't support encrypted 7z archives yet,
which means this cannot be a drop-in replacement for the 7z plugin.
Also it doesn't allow to create multi-volume files.

Yeah this lack of multi-volume support is exactly what I was about to file a bug report about. 

Would appreciate there being conditionality wrt pulling in the external 7z, rar, etc.
