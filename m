From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Tue, 21 Nov 2023 16:30:46 +0000
Message-ID: <267259.c1821261750@nixpkgs.nixlore.dev>
In-Reply-To: <267259@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#issuecomment-1821261750
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see that it might be still working, but it's archived (https://github.com/ProtonVPN/linux-app) on GitHub and will break eventually without warning/solution so keeping it another release seems unneeded?

`protonvpn-cli` had the same situation of having separate repos for versions, but version 3 does not work for people not using NetworkManager. This is something discovered after lots of issues complaining about not being able to use protonvpn. As I am maintaining the package and can't ensure that there will be breaking changes that might affect some users, I still can't see your argument as a valid reason to ditch the previous version. What if someone on the new version cannot use it and the previous one was working fine? I'd rather leave both.
