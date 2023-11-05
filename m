From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosConfigurations with `environment.noXlibs` can't be built with `nixos-rebuild build-vm`
Date: Sun, 05 Nov 2023 17:49:30 +0000
Message-ID: <265675.c1793802429@nixpkgs.nixlore.dev>
In-Reply-To: <265675@nixpkgs.nixlore.dev>
References: <265675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265675#issuecomment-1793802429
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm… Alas, `environment.noXlibs` break a lot of times in general, I guess there's some bad interaction with the test framework evaluation of the system and noXlibs but it's hard to untangle this and is usually busywork. I know that people have been discussing to remove noXlibs (cc @K900).
