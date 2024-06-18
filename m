From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgp: 1.15.1 -> 2.0
Date: Tue, 18 Jun 2024 15:54:43 +0000
Message-ID: <278232.c2176445598@nixpkgs.nixlore.dev>
In-Reply-To: <278232@nixpkgs.nixlore.dev>
References: <278232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278232#issuecomment-2176445598
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like capturing traces on NixOS was fixed with the 2.1 release (#320811).
I didn’t need to run setup.sh to capture (it doesn’t do much anyway except allowing to change the performance/power mode).

> `/sys/class/drm/card0` does not exist (it's card1 for some reason but the script hardcodes card0)

Seems like that was fixed in 2.1 as well. It now tries card0, card1 and more. (The amd_rmv stuff still doesn’t work, I guess that needs a different kernel module, or maybe some kernel option.)
