From: "petm5" <petm5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Be able to specify conditionFirstBoot in services.systemd
Date: Wed, 06 Mar 2024 20:35:15 +0000
Message-ID: <293112.c1981737210@nixpkgs.nixlore.dev>
In-Reply-To: <293112@nixpkgs.nixlore.dev>
References: <293112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293112#issuecomment-1981737210
X-GitHub-Login: petm5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-firstboot does not seem to be supported in NixOS yet, and in fact systemd's first-boot detection is [explicitly disabled](https://github.com/NixOS/nixpkgs/blob/4b721f2fc1d563e95c671c77092b59c4d45996b5/nixos/modules/system/boot/stage-2-init.sh#L133) in the second-stage init script.
