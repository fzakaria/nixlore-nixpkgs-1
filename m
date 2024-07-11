From: "victorhooi" <victorhooi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift-5.8
Date: Thu, 11 Jul 2024 22:16:36 +0000
Message-ID: <320900.c2224041031@nixpkgs.nixlore.dev>
In-Reply-To: <320900@nixpkgs.nixlore.dev>
References: <320900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320900#issuecomment-2224041031
X-GitHub-Login: victorhooi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm using flakes, via [this template](https://github.com/dustinlyons/nixos-config/).

I believe it's set to use unstable packages, via this line:

https://github.com/dustinlyons/nixos-config/blob/main/flake.nix#L4

Is there some way to revert just the swift package from 24.05 - if you think that might fix this issue?
