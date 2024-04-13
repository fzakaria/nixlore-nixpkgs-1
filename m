From: "julius-boettger" <julius-boettger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcegit: init at 2025.1
Date: Sat, 13 Apr 2024 19:59:52 +0000
Message-ID: <303865.c2053744508@nixpkgs.nixlore.dev>
In-Reply-To: <303865@nixpkgs.nixlore.dev>
References: <303865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303865#issuecomment-2053744508
X-GitHub-Login: julius-boettger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to test if all those `runtimeDeps` are really necessary, and it seems to run fine without `libXi`, `libXext`, `libXrandr` and `glew`. My testing was more rough than thorough, so I can't promise that removing these `runtimeDeps` really doesn't change anything, but I thought it could be of interest.
