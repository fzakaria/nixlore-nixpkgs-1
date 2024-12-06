From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Fri, 06 Dec 2024 22:33:46 +0000
Message-ID: <350069.c2524342326@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2524342326
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah I had to add `monado-vulkan-layers` into the extra packages for `services.wivrn.extraPackages`

That's not the intended location but I guess it works? Ideally it should be placed under `hardware.graphics.extraPackages`. `wivrn.extraPackages` is to add packages to the environment for the startup application
