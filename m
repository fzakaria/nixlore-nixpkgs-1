From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: intel compute-runtime (Intel GPU driver)
Date: Wed, 01 Nov 2023 22:39:08 +0000
Message-ID: <264522.c1789786569@nixpkgs.nixlore.dev>
In-Reply-To: <264522@nixpkgs.nixlore.dev>
References: <264522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264522#issuecomment-1789786569
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you just want hw-accelerated video, all you need is `intel-media-driver` added to `hardware.opengl.extraPackages`. The -sdk package is for development.
