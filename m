From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a Nixpkgs system for non-NixOS Linux and NetBSD
Date: Mon, 22 Apr 2024 19:40:36 +0000
Message-ID: <306038.c2070798138@nixpkgs.nixlore.dev>
In-Reply-To: <306038@nixpkgs.nixlore.dev>
References: <306038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306038#issuecomment-2070798138
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix can already build on non NixOS distros. Nixpkgs doesn't need to change anything, since this is for just the repository of packages that has been collected -- anything that you build on your own system without Nixpkgs wouldn't use this repo. You could install nix using the installer, and then use `nix-build <your default.nix>` in the repo you want to build, like in here https://nix.dev/tutorials/packaging-existing-software.html.
