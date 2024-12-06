From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Fri, 06 Dec 2024 23:02:48 +0000
Message-ID: <350069.c2524572891@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2524572891
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's not the intended location but I guess it works? Ideally it should be placed under `hardware.graphics.extraPackages`. `wivrn.extraPackages` is to add packages to the environment for the startup application

Odd.. I have it under `hardware.graphics.extraPackages` too when it threw that warning.
