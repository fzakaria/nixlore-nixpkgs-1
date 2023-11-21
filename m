From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.gitdb: 4.0.10 -> 4.0.11
Date: Tue, 21 Nov 2023 13:42:10 +0000
Message-ID: <268913.c1820949833@nixpkgs.nixlore.dev>
In-Reply-To: <268913@nixpkgs.nixlore.dev>
References: <268913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268913#issuecomment-1820949833
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SkyTemple is already broken on master, I will look into that, it's not connected to this change, and there is no point in updating its packages to 1.6 as those packages are only used by SkyTemple which didn't release 1.6 yet (https://download.skytemple.org/skytemple lists 1.5.5 as the newest version).
