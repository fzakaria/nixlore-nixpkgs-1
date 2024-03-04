From: "b-eyselein" <b-eyselein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondsel: init at 2024.1.0
Date: Mon, 04 Mar 2024 12:53:38 +0000
Message-ID: <284996.c1976519586@nixpkgs.nixlore.dev>
In-Reply-To: <284996@nixpkgs.nixlore.dev>
References: <284996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284996#issuecomment-1976519586
X-GitHub-Login: b-eyselein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've not tested Ondsel with an (recently) updated system, since the application became unresponsive after a settings change, but I've also thought about building Ondsel from source.

Since your PR already does that, I will probably close mine. There is only one small detail I saw: the check `Check pkgs/by-name / check` wants that the package is defined in `pkgs/by-name/on/ondsel`, not under `pkgs/applications/graphics/freecad`...
