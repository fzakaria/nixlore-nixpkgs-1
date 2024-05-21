From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Tue, 21 May 2024 05:40:48 +0000
Message-ID: <312811.c2121783423@nixpkgs.nixlore.dev>
In-Reply-To: <312811@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#issuecomment-2121783423
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have submitted a PR upstream and have changed the `libXNVCtrl` derivation to use the diff from the PR, except for the `3xx` legacy version.
