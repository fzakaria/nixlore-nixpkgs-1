From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 535.43.22 -> 535.43.23
Date: Fri, 26 Jan 2024 17:07:11 +0000
Message-ID: <283804.c1912394128@nixpkgs.nixlore.dev>
In-Reply-To: <283804@nixpkgs.nixlore.dev>
References: <283804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283804#issuecomment-1912394128
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That appears to just be the usual thing of the nvidia drivers on the stable branches not supporting newer kernels. The fix isn't actually required for the `production` driver on unstable.
