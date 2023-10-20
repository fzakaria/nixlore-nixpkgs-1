From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: enable gstreamer-good support
Date: Fri, 20 Oct 2023 03:18:15 +0000
Message-ID: <261305.c1772012200@nixpkgs.nixlore.dev>
In-Reply-To: <261305@nixpkgs.nixlore.dev>
References: <261305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261305#issuecomment-1772012200
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uninsane, Could you please check if you can still build `fractal-next`, based on the latest master?

The build timeouts in CI and also when I run `nixpkgs-review` locally. It seems it's not caused by this PR, as this problem is already present in master.

Edit: the build times on hydra seem to be about 30 minutes, is this normal?
