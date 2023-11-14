From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: LWJGL fails to locate libGL.so
Date: Tue, 14 Nov 2023 16:50:08 +0000
Message-ID: <267463.c1810679456@nixpkgs.nixlore.dev>
In-Reply-To: <267463@nixpkgs.nixlore.dev>
References: <267463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267463#issuecomment-1810679456
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't reproduce this problem.

Could you post the output of `glxinfo -B`? It's in the `mesa-demos` package.
