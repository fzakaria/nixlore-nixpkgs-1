From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bk: init at 0.6.0
Date: Fri, 10 Nov 2023 07:38:20 +0000
Message-ID: <266324.c1805238638@nixpkgs.nixlore.dev>
In-Reply-To: <266324@nixpkgs.nixlore.dev>
References: <266324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266324#issuecomment-1805238638
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package isn't referenced anywhere and thus won't be build. You have to either add it in `all-packages.nix` or, even better, move it into `pkgs/by-name` (check the Readme in the directory for an explanation on by-name).
