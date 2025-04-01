From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: remove unused libsoup_2_4 dependency
Date: Tue, 01 Apr 2025 21:56:50 +0000
Message-ID: <395311.c2770776618@nixpkgs.nixlore.dev>
In-Reply-To: <395311@nixpkgs.nixlore.dev>
References: <395311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395311#issuecomment-2770776618
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/NixOS/nixpkgs/pull/395063#issuecomment-2770631694
This reduces the number of packages that can potentially break to libsoup2 vs libsoup3 collisions, making that other PR less dangerous
