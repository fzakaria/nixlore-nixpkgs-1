From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nom: init at 2.0.2
Date: Mon, 13 Nov 2023 16:29:06 +0000
Message-ID: <266742.c1808507499@nixpkgs.nixlore.dev>
In-Reply-To: <266742@nixpkgs.nixlore.dev>
References: <266742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266742#issuecomment-1808507499
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, this package can't be built since `nom` isn't defined at top-level. It should be in `pkgs/by-name` https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
