From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: black/glitchy screen upon boot since https://github.com/NixOS/nixpkgs/pull/279789 with amd+nvidia GPUs in laptop
Date: Mon, 29 Jul 2024 11:13:01 +0000
Message-ID: <330379.c2255653166@nixpkgs.nixlore.dev>
In-Reply-To: <330379@nixpkgs.nixlore.dev>
References: <330379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330379#issuecomment-2255653166
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the confusion, above might be the reason for 24.05 issues which does not have #279789 merged in, but this issue mentiones `24.11` so unstable most likely

I tried to gather some discussion giving a clue on what might be happening and why, but I'm not the one who found the "fix":
- https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2106205288
- https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2148560802
- https://discourse.nixos.org/t/copying-custom-edid/31593/32

CC @jys1670 , who came up with the `FW_LOADER` fix
