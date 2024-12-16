From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] megasync: 4.9.1.0 -> 5.6.1.0
Date: Mon, 16 Dec 2024 11:50:46 +0000
Message-ID: <352162.c2545414285@nixpkgs.nixlore.dev>
In-Reply-To: <352162@nixpkgs.nixlore.dev>
References: <352162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352162#issuecomment-2545414285
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty easy. Just add to postInstall `wrapProgram $out/bin/megasync --prefix PATH : ${xorg.xrdb}/bin` (or similar, there are loads of examples in nixpkgs)
