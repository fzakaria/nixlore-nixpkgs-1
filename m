From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hyprland
Date: Tue, 04 Jun 2024 18:25:13 +0000
Message-ID: <317040.c2148146434@nixpkgs.nixlore.dev>
In-Reply-To: <317040@nixpkgs.nixlore.dev>
References: <317040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317040#issuecomment-2148146434
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I forgot to mentions that I am using flakes. I have updated my flake several times, and pushed the flake.lock bumps to my git repo, to no avail.

If you're using the flake then this issue does not belong in nixpkgs.
Your problem is the URL, please see https://github.com/hyprwm/Hyprland/issues/5891.
