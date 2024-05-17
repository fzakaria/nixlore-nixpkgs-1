From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asusctl: possibly missing dependencies after 6.0.X
Date: Fri, 17 May 2024 07:08:11 +0000
Message-ID: <312319.c2116895650@nixpkgs.nixlore.dev>
In-Reply-To: <312319@nixpkgs.nixlore.dev>
References: <312319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312319#issuecomment-2116895650
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me like your config still has a reference to the old store path: `21149 09:03:15.669172 openat(AT_FDCWD, "/nix/store/n8awq0hbwd8f3bgkpm635574lh2qfyp1-asusctl-5.0.10/share/asusd/anime/custom/sonic-run.gif", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
`
