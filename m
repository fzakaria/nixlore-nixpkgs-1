From: "TotalTaxAmount" <TotalTaxAmount@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replaceVarsWith: Have a way to ignore failed replacements
Date: Thu, 19 Jun 2025 03:56:01 +0000
Message-ID: <414865.c2986515591@nixpkgs.nixlore.dev>
In-Reply-To: <414865@nixpkgs.nixlore.dev>
References: <414865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414865#issuecomment-2986515591
X-GitHub-Login: TotalTaxAmount
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, it seems like something that would be useful to have for configuring apps that do not yet have nix supported configuration deceleration (such as eww for home-manager). Currently, the home-manager eww module symlinks  `$XDG_CONFIG_HOME/eww` to a user specified directory. I have multiple config files in said config directory that need similar replacements but don't all have every one. It would be very repetitive and time consuming to write a replacement for each individual file.
