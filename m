From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-pcrlock cannot find upstream *.pcrlock files due to hardcoded /usr reference
Date: Fri, 15 Nov 2024 22:41:13 +0000
Message-ID: <356178.c2480066348@nixpkgs.nixlore.dev>
In-Reply-To: <356178@nixpkgs.nixlore.dev>
References: <356178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356178#issuecomment-2480066348
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We may want to file an upstream issue about this. We might not. I don't know whether we should, since this problem only occurs when deviating from FHS

We should not. There is nothing they can do here 

We can just do the same as what we do for all other systemd components. Use environment.etc

I have a WIP here https://github.com/arianvp/nixos-stuff/blob/master/configs/framework/pcrlock.nix
