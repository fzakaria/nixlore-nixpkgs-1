From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos/unl0kr]: Regression with current kernels if DRM backend is not enabled
Date: Sun, 23 Mar 2025 20:33:45 +0000
Message-ID: <379813.c2746411435@nixpkgs.nixlore.dev>
In-Reply-To: <379813@nixpkgs.nixlore.dev>
References: <379813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379813#issuecomment-2746411435
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's suspected that systemd's config on initrd is the culprit. Haven't gotten to dissect it though
