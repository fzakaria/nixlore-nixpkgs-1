From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vue-language-server: init at 2.0.21
Date: Fri, 14 Jun 2024 22:14:28 +0000
Message-ID: <319134.c2168828901@nixpkgs.nixlore.dev>
In-Reply-To: <319134@nixpkgs.nixlore.dev>
References: <319134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319134#issuecomment-2168828901
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could add an alias in `pkgs/development/node-packages/aliases.nix`, so it still works for people using `nodePackages."@volar/vue-language-server"`.
