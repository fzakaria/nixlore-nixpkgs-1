From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji-color,openmoji-black: 14.0.0 -> 15.0.0
Date: Thu, 14 Mar 2024 23:47:39 +0000
Message-ID: <275871.r1937901053@nixpkgs.nixlore.dev>
In-Reply-To: <275871@nixpkgs.nixlore.dev>
References: <275871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275871#pullrequestreview-1937901053
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 275871` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- openmoji-black
- openmoji-color

old files
```
results/openmoji-black/share/fonts/truetype/OpenMoji-Black.ttf
results/openmoji-color/share/fonts/truetype/OpenMoji-Color.ttf
```
new file:
```
results/openmoji-black/share/fonts/truetype/OpenMoji-black-glyf.ttf
results/openmoji-black/share/fonts/woff2/OpenMoji-black-glyf.woff2
results/openmoji-color/share/fonts/truetype/OpenMoji-color-colr0_svg.ttf
results/openmoji-color/share/fonts/woff2/OpenMoji-color-colr0_svg.woff2
```
---

Looks pretty good to me. A concern i have is that adding a unsupported entry into `fontFormats` will be ignored and not even show a eval trace to the user. Could you add an assert ensuring all configured values are supported?
