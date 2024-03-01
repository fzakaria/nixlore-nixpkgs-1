From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/komga: add service hardening and misc format changes.
Date: Fri, 01 Mar 2024 10:24:10 +0000
Message-ID: <292477.c1972923155@nixpkgs.nixlore.dev>
In-Reply-To: <292477@nixpkgs.nixlore.dev>
References: <292477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292477#issuecomment-1972923155
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While the hardening (mostly) seems fine to me komga I'm not sure a `ProtectHome` is a good idea in this case, at least without informing the user, as I can see someone blindly adding mangas/comics/epubs to their home folder and giving groups permissions to komga.

any concern that it may break some existing use case is reason enough to me to remove it, its easy enough to add back in config individually anyway.

will update the commit to remove `ProtectHome`
tomorrow

thanks!
