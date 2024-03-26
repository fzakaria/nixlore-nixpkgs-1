From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itsycal: init at 0.15.3
Date: Tue, 26 Mar 2024 23:01:27 +0000
Message-ID: <299294.c2021609697@nixpkgs.nixlore.dev>
In-Reply-To: <299294@nixpkgs.nixlore.dev>
References: <299294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299294#issuecomment-2021609697
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like you'll have to migrate to `pkgs/by-name`:

- remove the entry from `all-packages.nix`
- create corresponding new directories in the `pkgs/by-name` folder
- `default.nix` -> `package.nix`
