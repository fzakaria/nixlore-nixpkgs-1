From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mangohud: missing libX11.so
Date: Thu, 29 May 2025 05:13:45 +0000
Message-ID: <411956.c2918316248@nixpkgs.nixlore.dev>
In-Reply-To: <411956@nixpkgs.nixlore.dev>
References: <411956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411956#issuecomment-2918316248
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does this work on a conventional linux distro? Do they just hope everything will be compatible with the system libX11.so? If so, I think doing the same here might be the best choice (maybe in a separate wrapped package, so people can still use the regular version if they experience issues).
