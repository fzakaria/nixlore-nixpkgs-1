From: "mfresia" <mfresia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-mirror: init at 0.5.4
Date: Sat, 06 Jan 2024 16:46:11 +0000
Message-ID: <278162.c1879751830@nixpkgs.nixlore.dev>
In-Reply-To: <278162@nixpkgs.nixlore.dev>
References: <278162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278162#issuecomment-1879751830
X-GitHub-Login: mfresia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it be inconvenient to read the configuration files from `$out/etc`, since they are read-only? I think this package is for distros that use dpkg, such as Debian and Ubuntu, and makes no sense for NixOS. IMO, it is fine without patching. If necessary, you can write a module with home-manager or something and put the configuration in `/etc`.
> 
> What kind of usage do you expect, @mfresia?

Previously I created a local Debian mirror to be able to update several machines located in industrial installations in segregated networks. We use Debian as our main operating system. As a developer, I switched to NixOS and realized that apt-mirror was not among the available packages. For the moment I solved it with aptly, available among the packages even if it is not the same thing. I thank you for all the efforts you are making, regardless of whether you decide to complete the work or not.
