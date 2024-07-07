From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] portfolio: 0.69.0 -> 0.69.1
Date: Sun, 07 Jul 2024 20:20:40 +0000
Message-ID: <325330.c2212560183@nixpkgs.nixlore.dev>
In-Reply-To: <325330@nixpkgs.nixlore.dev>
References: <325330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325330#issuecomment-2212560183
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And it looks like you intended to move `portfolio` to `pkgs/by-name/`, but the corresponding commit only reformats the file and doesn't actually move it.

oh yeah that is my bad, i selected the wrong commit message.... i wanted to migrate it first, but as top-level-packages applies overrides i dropped that idea... 

edit: nvm, i removed the override and use jdk17 as input there.
