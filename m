From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Sat, 13 Apr 2024 20:05:48 +0000
Message-ID: <303865.c2053745733@nixpkgs.nixlore.dev>
In-Reply-To: <303865@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#issuecomment-2053745733
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just tried to test if all those `runtimeDeps` are really necessary, and it seems to run fine without `libXi`, `libXext`, `libXrandr` and `glew`. My testing was more rough than thorough, so I can't promise that removing these `runtimeDeps` really doesn't change anything, but I thought it could be of interest.

Yeah, looks like this works for me too. (I just copied this list from another derivation using AvaloniaUI)

(By the way, it looks like only `glew` was unused, the other 3 are actually still included and used by the program. They are propagated by `libX11`)
