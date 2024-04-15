From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpadneo: 0.9.6 -> 0.9.6-unstable-2024-03-10
Date: Mon, 15 Apr 2024 16:47:54 +0000
Message-ID: <296702.c2057359703@nixpkgs.nixlore.dev>
In-Reply-To: <296702@nixpkgs.nixlore.dev>
References: <296702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296702#issuecomment-2057359703
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also using xanmod kernel. So it's two different overlays there


My kernel selection looks like

`boot.kernelPackages = lib.mkForce pkgs.linux_xanmod_latest_snowflake;`
