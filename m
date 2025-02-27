From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/dhcpcd: fix hostname via DHCP
Date: Thu, 27 Feb 2025 08:15:18 +0000
Message-ID: <385348.c2687209175@nixpkgs.nixlore.dev>
In-Reply-To: <385348@nixpkgs.nixlore.dev>
References: <385348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385348#issuecomment-2687209175
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > About the dhcpcd package and the `"--with-default-hostname=nixos"` flag,
> 
> The only other value I can think of is `nixpkgs` -- can that work? (I'm not opposed to `nixos`, but agree it's nice to separate Nixpkgs from NixOS.)

Wait, what's the default hostname if we don't specify any configure time option? Do we _need_ to set anything here?
