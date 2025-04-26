From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/flashprog: Enable depending NixOS modules
Date: Sat, 26 Apr 2025 21:09:22 +0000
Message-ID: <389346.c2832618418@nixpkgs.nixlore.dev>
In-Reply-To: <389346@nixpkgs.nixlore.dev>
References: <389346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389346#issuecomment-2832618418
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m not happy with breaking the use case of people using `flashprog` (even maybe on a non-nixos system or for people on nixos not using the module)

If someone uses flashprog on non-NixOS the udev rules are ignored anyways, I think. NixOS users not using the module should use the module if they expect a working program.
