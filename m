From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hardware.nvidia-container-toolkit.enable` doesn't work with Jetson devices
Date: Thu, 26 Sep 2024 21:55:12 +0000
Message-ID: <344729.c2378007152@nixpkgs.nixlore.dev>
In-Reply-To: <344729@nixpkgs.nixlore.dev>
References: <344729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344729#issuecomment-2378007152
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also recommend that we don't remove the currently deprecated `enableNvidia` options entirely until this issue is resolved, as jetpack-nixos uses the value of that option to determine if the CDI files need to be generated. Of course jetpack-nixos can instead make its own option for this, but it would end up being less seamless perhaps.
