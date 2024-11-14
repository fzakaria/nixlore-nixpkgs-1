From: "hgouni" <hgouni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Lem Editor
Date: Thu, 14 Nov 2024 15:54:28 +0000
Message-ID: <338935.c2476774723@nixpkgs.nixlore.dev>
In-Reply-To: <338935@nixpkgs.nixlore.dev>
References: <338935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338935#issuecomment-2476774723
X-GitHub-Login: hgouni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should work now: `nix run github:lem-project/lem#lem-sdl2` for the GUI variant. There's still a couple remaining issues, namely how to package/load things in contrib. For instance M-x load-library won't work.
