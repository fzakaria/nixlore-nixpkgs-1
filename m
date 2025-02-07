From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get better content addressed store support into OCI image spec
Date: Fri, 07 Feb 2025 12:19:58 +0000
Message-ID: <374288.c2642774374@nixpkgs.nixlore.dev>
In-Reply-To: <374288@nixpkgs.nixlore.dev>
References: <374288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374288#issuecomment-2642774374
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the  erofs / https://github.com/dragonflyoss/nydus folks might also be interested in this.

From what I vaguely understand they keep a big erfos-metadata-image which records in which content-addressed blob each file-path in the final container lives and then combine that with file-backed mounts so that they don't have to worry about overlayfs ordering.

Having more of this functionality directly in OCI probably simplifies *a lot* for them.
