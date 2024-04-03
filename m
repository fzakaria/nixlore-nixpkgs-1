From: "myned" <myned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Temporary ABI incompatibility between plugins built for upstream rofi and rofi-wayland
Date: Wed, 03 Apr 2024 21:29:14 +0000
Message-ID: <298539.c2035628176@nixpkgs.nixlore.dev>
In-Reply-To: <298539@nixpkgs.nixlore.dev>
References: <298539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298539#issuecomment-2035628176
X-GitHub-Login: myned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For other distros, you can [build rofi-calc from source](https://github.com/svenstaro/rofi-calc?tab=readme-ov-file#from-source) using rofi-wayland headers, or probably downgrade rofi-wayland to version 1.7.5+wayland1, but the latter is untested and you may run into other issues that are fixed with recent versions.
