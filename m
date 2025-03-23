From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 0ad Failed to launch, segmentation fault.
Date: Sun, 23 Mar 2025 09:14:24 +0000
Message-ID: <392289.c2746105896@nixpkgs.nixlore.dev>
In-Reply-To: <392289@nixpkgs.nixlore.dev>
References: <392289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392289#issuecomment-2746105896
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You likely want `zeroadPackages.zeroad` instead of `zeroadPackages.zeroad-unwrapped`. `-unwrapped` indicates that some necessary setup is missing from the package, usually because the wrapped version has to be done in a separate package.

> ### Notify maintainers
> 
> *No response*

![Image](https://github.com/user-attachments/assets/62ed0583-a473-49f1-a52c-de7f21b0e6ac)

CC @chvp, `zeroadPackages.zeroad` doesn't show up on [the package search site](https://search.nixos.org/packages?channel=unstable&type=packages&query=zeroadPackages.zeroad). Do you happen to know why?
