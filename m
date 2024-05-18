From: "Carlosjrlu" <Carlosjrlu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Sat, 18 May 2024 14:42:13 +0000
Message-ID: <302059.c2118845168@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2118845168
X-GitHub-Login: Carlosjrlu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zen Kernel doesn't have this problem for me and doesn't break TTY.
`boot.kernelPackages = pkgs.linuxPackages_zen;`
