From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-vaapi-driver: init fails
Date: Mon, 08 Jul 2024 21:49:07 +0000
Message-ID: <325376.c2215407169@nixpkgs.nixlore.dev>
In-Reply-To: <325376@nixpkgs.nixlore.dev>
References: <325376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325376#issuecomment-2215407169
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this myself on the stable `555.58.2` driver.

Could you try running it with `LD_DEBUG=libs` and posting the loader behavior around `init CUDA ERROR 'unknown error' (999)`?
