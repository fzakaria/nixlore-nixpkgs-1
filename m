From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolong: init at 1.4.0
Date: Fri, 26 Jul 2024 08:16:02 +0000
Message-ID: <327803.r2201209175@nixpkgs.nixlore.dev>
In-Reply-To: <327803@nixpkgs.nixlore.dev>
References: <327803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327803#pullrequestreview-2201209175
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's not used as a python module, just put it in pkgs/by-name. Otherwise you can add `toolong = with python3Packages; toPythonApplication toolong` in `all-packages.nix`.
