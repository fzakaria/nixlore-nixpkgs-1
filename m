From: "Kaydax" <Kaydax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: polymc
Date: Wed, 18 Dec 2024 19:17:23 +0000
Message-ID: <365781.c2552089888@nixpkgs.nixlore.dev>
In-Reply-To: <365781@nixpkgs.nixlore.dev>
References: <365781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365781#issuecomment-2552089888
X-GitHub-Login: Kaydax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It was ultimately a good thing because one of the features that PolyMC provides is non-Majong account authentication, which has been rejected by both [Prismlauncher maintainers](https://github.com/PrismLauncher/PrismLauncher/pull/543) and [nixpkgs maintainers](https://github.com/NixOS/nixpkgs/pull/313011#pullrequestreview-2065269956) for its risk in breaking Minecraft's EULA. If you want your technical/security reason, you get one by asking.

PolyMC does not support third party auth unless a player already owns an account and has added their paid account to the launcher. This does not violate the EULA or allows for piracy.

As for technical reasons to have it alongside prism:
- Support for downloading from curseforge directly in launcher without the need of using the browser
- Support for FTB modpacks
- Support for authlib injector when a user has a valid premium account

And we have more features planned soon.

If you have any more technical questions feel free to ask
