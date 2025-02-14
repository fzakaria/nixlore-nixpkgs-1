From: "alt-romes" <alt-romes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-validation-layers: Generalize to platforms.all
Date: Fri, 14 Feb 2025 21:46:01 +0000
Message-ID: <381892.c2660329995@nixpkgs.nixlore.dev>
In-Reply-To: <381892@nixpkgs.nixlore.dev>
References: <381892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381892#issuecomment-2660329995
X-GitHub-Login: alt-romes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure X libs are never useful outside of Linux? X itself exists in a lot of places, albeit obscurely.

I'm not sure, but this is uniform with what's currently done for other vulkan-X packages such as vulkan loader:

https://github.com/NixOS/nixpkgs/blob/0ff09db9d034a04acd4e8908820ba0b410d7a33a/pkgs/by-name/vu/vulkan-loader/package.nix#L27-L28
