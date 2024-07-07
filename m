From: "KiruyaMomochi" <KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koboldcpp: init at 1.66
Date: Sun, 07 Jul 2024 07:22:33 +0000
Message-ID: <314450.c2212352501@nixpkgs.nixlore.dev>
In-Reply-To: <314450@nixpkgs.nixlore.dev>
References: <314450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314450#issuecomment-2212352501
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DontEatOreo Apologize for my tardy reply. I'm still facing this issue. I need to add `addDriverRunpath` and define `CUDA_DOCKER_ARCH`. I have already set `hardware.graphics.enable`.
