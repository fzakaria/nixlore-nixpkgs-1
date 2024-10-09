From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add `system.build.toplevelFor.<system>`
Date: Wed, 09 Oct 2024 23:15:13 +0000
Message-ID: <347549.c2403602412@nixpkgs.nixlore.dev>
In-Reply-To: <347549@nixpkgs.nixlore.dev>
References: <347549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347549#issuecomment-2403602412
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to generate VMs of my config with a different `system` easily

I was thinking of using this in combination with a new option `system.build.vmOn.<system>`

This would allow me to construct an `aarch64-linux` VM from a `x86_64-linux` configuration just by accessing `system.aarch64-linux.system.build.vmOn.x86_64-linux`
