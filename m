From: "KneeCapStealer" <KneeCapStealer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: _7zz
Date: Thu, 07 Nov 2024 14:22:41 +0000
Message-ID: <353119.c2462364361@nixpkgs.nixlore.dev>
In-Reply-To: <353119@nixpkgs.nixlore.dev>
References: <353119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353119#issuecomment-2462364361
X-GitHub-Login: KneeCapStealer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to install phpactor, and I get this same error. However I can't find any way to use the fix for the phpactor package.
I'm new to nixos, but looking through the phpactor and php nix files in nixpkgs, I can't find a way to change the configuration of composer that is included somehow inside of the php package. If I add composer to the systemPackages then phpactor will still use the other one, and give errors.
