From: "jorikvanveen" <jorikvanveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] posting: init at 2.3.0
Date: Mon, 10 Mar 2025 22:46:56 +0000
Message-ID: <353386.c2712015859@nixpkgs.nixlore.dev>
In-Reply-To: <353386@nixpkgs.nixlore.dev>
References: <353386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353386#issuecomment-2712015859
X-GitHub-Login: jorikvanveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, I'm not sure I completely understand. All the existing packages I can find that are under `pkgs/by-name` and use `buildPythonApplication` seem to reference `python.pkgs`, `python3.pkgs` or `python3xxPackages`.  Are you saying I'm supposed to be using the first one? Can you give an example of a package that handles this correctly?
