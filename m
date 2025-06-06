From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlitestudio: include official plugins
Date: Fri, 06 Jun 2025 06:55:07 +0000
Message-ID: <413765.c2948284724@nixpkgs.nixlore.dev>
In-Reply-To: <413765@nixpkgs.nixlore.dev>
References: <413765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413765#issuecomment-2948284724
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you measure the closure size change with this (`nix-build -A sqlitestudio` with and without, `nix path-info -hS ./result` and `nix path-info -hs ./result`)
