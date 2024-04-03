From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config duplicates multiple same mounted drives causing error during system building
Date: Wed, 03 Apr 2024 20:54:11 +0000
Message-ID: <283889.c2035572181@nixpkgs.nixlore.dev>
In-Reply-To: <283889@nixpkgs.nixlore.dev>
References: <283889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283889#issuecomment-2035572181
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if this is OK to do, but manually deleting the multiple entries in `hardware-configuration.nix` will let you run `nixos-install`.

Yes, manual deletion will let you run the command, but I think it is better if this issue will be automatically managed to prevent the described scenario.
