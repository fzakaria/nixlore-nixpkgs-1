From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] winePackages.{stable,unstable,staging}: * -> 9.0; winetricks: 20230212 -> 20240105
Date: Fri, 19 Jan 2024 18:48:26 +0000
Message-ID: <281905.c1900932027@nixpkgs.nixlore.dev>
In-Reply-To: <281905@nixpkgs.nixlore.dev>
References: <281905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281905#issuecomment-1900932027
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say that it's better to add `waylandSupport = true` to the `full` set, instead of having a dedicated `wine-wayland` package only for it. (Consider that the user also has to make some registry edits, it's something that is intentionally hidden. Making a dedicated package makes no sense, IMO)

Then, when it'll be more stable, it could be supported by `base` as well (or even right now, if it doesn't make the derivation significant bigger).

(BTW, [relevant discussion on Arch](https://gitlab.archlinux.org/archlinux/packaging/packages/wine/-/issues/11))
