From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: force enable switch-to-configuration when installing bootloader
Date: Thu, 12 Sep 2024 12:44:50 +0000
Message-ID: <341288.c2346184667@nixpkgs.nixlore.dev>
In-Reply-To: <341288@nixpkgs.nixlore.dev>
References: <341288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341288#issuecomment-2346184667
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaced it with a combination of a new option and an assertion on its value. For bonus points, you can now attempt to force install a bootloader on whatever funny partition setup you came up with.
