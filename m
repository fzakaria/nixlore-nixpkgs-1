From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome: rewrites doesnt get written in the AdGuardHome.yaml
Date: Thu, 06 Feb 2025 01:19:29 +0000
Message-ID: <379646.c2638389264@nixpkgs.nixlore.dev>
In-Reply-To: <379646@nixpkgs.nixlore.dev>
References: <379646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379646#issuecomment-2638389264
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It think the format is wrong, shouldn't it be `services.adguardhome.settings.filtering.rewrites`?

This is my config which works https://github.com/rhoriguchi/nixos-setup/blob/master/configuration/devices/headless/router/adguardhome.nix
