From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes
Date: Mon, 04 Nov 2024 18:32:14 +0000
Message-ID: <353405.c2455428234@nixpkgs.nixlore.dev>
In-Reply-To: <353405@nixpkgs.nixlore.dev>
References: <353405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353405#issuecomment-2455428234
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It worked by adding extraLibraries = pkgs: [ pkgs.xorg.libxcb ];
