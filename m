From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perlless: correct documented warning
Date: Mon, 19 Aug 2024 08:29:28 +0000
Message-ID: <328513.c2295977748@nixpkgs.nixlore.dev>
In-Reply-To: <328513@nixpkgs.nixlore.dev>
References: <328513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328513#issuecomment-2295977748
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At this point, should we just add nixos-rebuild to environement.systemPackages in this profiles and remove the warning entirely?

I would agree but then the option of `system.disableInstallerTools` would no longer be honoured.
