From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: nuke sycoca on activation
Date: Mon, 15 Apr 2024 21:08:02 +0000
Message-ID: <292748.c2057812044@nixpkgs.nixlore.dev>
In-Reply-To: <292748@nixpkgs.nixlore.dev>
References: <292748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292748#issuecomment-2057812044
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should improve with the kservice changes in the next unstable update.

I just updated and tested it.

It does fix the majority of icons, however for some reason the `org.kde.dolphin.desktop` icon shows up as blank.

If I click on it though, the icon comes up just fine. Close it, and it's back to the blank icon again.
