From: "michaelvanstraten" <michaelvanstraten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: automatic-ripping-machine
Date: Tue, 13 May 2025 04:57:28 +0000
Message-ID: <370710.c2875051090@nixpkgs.nixlore.dev>
In-Reply-To: <370710@nixpkgs.nixlore.dev>
References: <370710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370710#issuecomment-2875051090
X-GitHub-Login: michaelvanstraten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've packaged up arm as a package + nixosModule [here](https://github.com/michaelvanstraten/systems/tree/60ae35936e13d438bdf408e038f0caf16038d9ae/hosts/dxp4800plus/automated-ripping-machine). The only thing still missing is the actual handbrake-cli and other binary build Inputs. 

The services runs, but I haven't tested ripping yet.

Someone definitely needs to look over the config handling in arm, meaning this bit:

https://github.com/automatic-ripping-machine/automatic-ripping-machine/blob/1122d0e449345a10f3626abd024009fc9df36a4f/arm/config/config.py#L34-L65
