From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_testing_bcachefs
Date: Thu, 19 Oct 2023 01:32:52 +0000
Message-ID: <261936.c1769749629@nixpkgs.nixlore.dev>
In-Reply-To: <261936@nixpkgs.nixlore.dev>
References: <261936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261936#issuecomment-1769749629
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, this is due to this patch: https://github.com/NixOS/nixpkgs/blob/4e1a54c1ae99ca42cdd2d0d6227377fa03d0ab15/pkgs/top-level/linux-kernels.nix#L216
