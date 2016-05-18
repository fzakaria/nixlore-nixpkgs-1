From: "rrnewton" <rrnewton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Any way for LD_LIBRARY_PATH to *not* break nix-env's absolute paths for dynamic libs
Date: Wed, 18 May 2016 17:41:01 +0000
Message-ID: <327854.c2232712732@nixpkgs.nixlore.dev>
In-Reply-To: <327854@nixpkgs.nixlore.dev>
References: <327854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327854#issuecomment-2232712732
X-GitHub-Login: rrnewton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin, yes indeed it would be great to fix it.  I really want to be able to tell people "run this command; it's nix so I can guarantee it will do the same thing for you as for me". But in a multi-user environment sitting on top of another distro... we just haven't fully been able to realize that dream.  This is one the things we trip over.
