From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omnom: 0.3.0 -> 0.4.0; nixos/omnom: fix module
Date: Wed, 21 May 2025 15:40:14 +0000
Message-ID: <409314.c2898418537@nixpkgs.nixlore.dev>
In-Reply-To: <409314@nixpkgs.nixlore.dev>
References: <409314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409314#issuecomment-2898418537
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Interesting. I'm curious, what are module documentations supposed to contain in general? and what would you consider as a line to draw for users to figure out how to use the application, themselves?
> 
> Usually it's a minimal ready to use nix snippet with explanations to get the service working, e.g. see https://nixos.org/manual/nixos/stable/#module-services-gotosocial

I see. Well, the issue here is that we'd have to keep both the config in the test and the one in the doc up-to-date. In [NGIpkgs](https://github.com/ngi-nix/ngipkgs/), we have the notion of [examples](https://github.com/ngi-nix/ngipkgs/blob/52c0b887994e3f497ef21878ccfc2c7b8b292d5c/projects/Cryptpad/demo.nix) which are fed to [tests](https://github.com/ngi-nix/ngipkgs/blob/52c0b887994e3f497ef21878ccfc2c7b8b292d5c/projects/Cryptpad/demo-test.nix) and also rendered in [the documentation](https://ngi.nixos.org/project/Cryptpad/).

If we're gonna document the service configuration, I think it would be ideal if we do it in a way that it's always tested and automatically updated.
