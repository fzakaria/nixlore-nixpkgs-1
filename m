From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/openrazer: Error: passing argument 3 of 'device_find_child' from incompatible pointer type []
Date: Thu, 01 May 2025 20:56:55 +0000
Message-ID: <403319.c2845759036@nixpkgs.nixlore.dev>
In-Reply-To: <403319@nixpkgs.nixlore.dev>
References: <403319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403319#issuecomment-2845759036
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a duplicate of #393664, fixed by #384992 (which probably needs backporting to stable now that 6.14 is the latest kernel version).
