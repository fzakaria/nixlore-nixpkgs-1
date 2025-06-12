From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos_render_docs: fix weird rendered UTF-8 arrows to ASCII ones
Date: Thu, 12 Jun 2025 17:54:05 +0000
Message-ID: <415845.c2967732570@nixpkgs.nixlore.dev>
In-Reply-To: <415845@nixpkgs.nixlore.dev>
References: <415845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415845#issuecomment-2967732570
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well that's the font rendering them on the right half of the character cell for some reason. I don't know; we don't have a policy for using UTF-8. There are some codes that are essentially equivalent in meaning, maybe those have wider/better support among fonts? One could also argue to stay compatible with 1980s terminals for... reasons, but I'd prefer these reasons to be explicit.
