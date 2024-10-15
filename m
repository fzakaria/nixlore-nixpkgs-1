From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_zen: 6.10.9-zen1 -> 6.11.2-zen1; linuxKernel.kernels.linux_lqx: 6.10.9-lqx1 -> 6.11.2-lqx1
Date: Tue, 15 Oct 2024 18:14:30 +0000
Message-ID: <347734.c2414700593@nixpkgs.nixlore.dev>
In-Reply-To: <347734@nixpkgs.nixlore.dev>
References: <347734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347734#issuecomment-2414700593
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: As the zen kernel should also struggle on auto backporting due to https://github.com/NixOS/nixpkgs/commit/988bf19f2cae199f133475a403ab8b909bbae3d0 you might want to do a similar backport to what was done here for xanmod https://github.com/NixOS/nixpkgs/pull/348702
