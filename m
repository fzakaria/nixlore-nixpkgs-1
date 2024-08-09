From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Fri, 09 Aug 2024 18:44:05 +0000
Message-ID: <284507.c2278537723@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#issuecomment-2278537723
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have linked this pull request to some reddit questions about GPU use with docker/podman on NixOS where others are trying to find their way through it.

Thanks a lot for this @stuzenz. Just a reminder that this feature was updated in subsequent PR's and that `virtualisation.containers.cdi.static` and `virtualisation.containers.cdi.dynamic` are no longer a thing. `hardware.nvidia-container-toolkit.enable` should be used instead.
