From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: hostsblock
Date: Mon, 30 Oct 2023 10:38:08 +0000
Message-ID: <264311.c1784911150@nixpkgs.nixlore.dev>
In-Reply-To: <264311@nixpkgs.nixlore.dev>
References: <264311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264311#issuecomment-1784911150
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, I had no idea I am supposed to. 
I did move it to the `systemPackages` and ran `nixos-rebuild switch`. 
It does not find the hostsblock services either. 

I am used to hblock just working out of the box (on Arch) and that one is still maintained, while hostsblock seems deprecated. 

There, I never needed to configure any systemd services, or anything.
