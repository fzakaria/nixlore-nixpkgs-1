From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `networking.hostName` requires reboot
Date: Wed, 25 Dec 2024 16:58:51 +0000
Message-ID: <363368.c2561951965@nixpkgs.nixlore.dev>
In-Reply-To: <363368@nixpkgs.nixlore.dev>
References: <363368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363368#issuecomment-2561951965
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Set new hostname and call `systemctl restart hostname.service`.

Does that also work the same in NixOS? If so, all that would be required would be to make that service restart when the hostname is changed by way of adding a restart trigger that depends on the hostname option's value.
