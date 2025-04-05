From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pkgs/top-level/config.nix: add selinux support
Date: Sat, 05 Apr 2025 14:28:13 +0000
Message-ID: <396168.c2780758858@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168#issuecomment-2780758858
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows for toggling support for packages being able to use SELinux and have policies which change the behavior. So for example, systemd, it would allow for you to write services which changes the context inside of the service.

> I'm pretty sure nix daemon discards all selinux stuff when adding paths to nix store?

I'm not sure but that's why I'm working on this. The hope is to figure out how to make it work.
