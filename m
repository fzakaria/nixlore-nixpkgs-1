From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: Add accelerationDevices config option for hardware acceleration
Date: Sun, 02 Feb 2025 21:30:37 +0000
Message-ID: <376339.r2588641092@nixpkgs.nixlore.dev>
In-Reply-To: <376339@nixpkgs.nixlore.dev>
References: <376339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376339#pullrequestreview-2588641092
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about this again. Having `accelerationDevices = [ ]` mean `PrivateDevices = true` is probably more intuitive.
