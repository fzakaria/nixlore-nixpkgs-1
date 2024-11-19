From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] util-linux: 2.39.4 -> 2.40.2
Date: Tue, 19 Nov 2024 14:24:32 +0000
Message-ID: <333467.c2485861383@nixpkgs.nixlore.dev>
In-Reply-To: <333467@nixpkgs.nixlore.dev>
References: <333467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333467#issuecomment-2485861383
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs `"--with-tmpfilesdir=${placeholder "out"}/lib/tmpfiles.d"` in configureFlags to build.
