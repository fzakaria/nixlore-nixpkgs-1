From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: colmapWithCuda: build failure
Date: Mon, 19 Feb 2024 13:00:45 +0000
Message-ID: <275113.c1952404023@nixpkgs.nixlore.dev>
In-Reply-To: <275113@nixpkgs.nixlore.dev>
References: <275113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275113#issuecomment-1952404023
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I get C++ ABI unknown reference errors on a few packages.

(If you only get these errors when CUDA is enabled) I suspect colmap needs this: https://github.com/NixOS/nixpkgs/blob/40e221feff8a3cd68c683ef6e5f0bed3c769bace/pkgs/development/libraries/opencv/4.x.nix#L90-L93
