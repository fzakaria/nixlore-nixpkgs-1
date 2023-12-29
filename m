From: "shadyalfred" <shadyalfred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee not working
Date: Fri, 29 Dec 2023 16:29:58 +0000
Message-ID: <267540.c1872204220@nixpkgs.nixlore.dev>
In-Reply-To: <267540@nixpkgs.nixlore.dev>
References: <267540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267540#issuecomment-1872204220
X-GitHub-Login: shadyalfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember trying to set this up but it gave an error because offload mode didn’t support my legacy driver. Did you try to run `glxinfo -B` with it? It should show in the output that you’re using the Nvidia driver.
