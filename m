From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: fix NVENC
Date: Wed, 19 Feb 2025 22:43:16 +0000
Message-ID: <383402.c2669927777@nixpkgs.nixlore.dev>
In-Reply-To: <383402@nixpkgs.nixlore.dev>
References: <383402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383402#issuecomment-2669927777
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is also `nixpkgs.config.cudaSupport = true;` just in case.

seems like this doesn't make the package build with cuda for me. needed the override for it to build correctly
