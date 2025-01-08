From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fractal v9
Date: Wed, 08 Jan 2025 08:03:59 +0000
Message-ID: <371718.c2576991189@nixpkgs.nixlore.dev>
In-Reply-To: <371718@nixpkgs.nixlore.dev>
References: <371718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371718#issuecomment-2576991189
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should not be a requirement to use fractal on NixOS

FWIW you would usually get the package as a download from Hydra. In this case the last iteration of the package was not built: https://hydra.nixos.org/build/284195784
The issue should resolve itself next time the channel gets bumped.
