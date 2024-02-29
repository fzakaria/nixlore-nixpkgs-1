From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.35.0 -> 0.36.0; hyprlandPlugins.hy3: 0.35.0 -> unstable-2024-02-23
Date: Thu, 29 Feb 2024 08:51:19 +0000
Message-ID: <292279.c1970679256@nixpkgs.nixlore.dev>
In-Reply-To: <292279@nixpkgs.nixlore.dev>
References: <292279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292279#issuecomment-1970679256
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should also be backported.

Breaking changes [aren't eligible for backports](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases), unless they're something like an online service that won't work without being on the latest version, or a security fix.
