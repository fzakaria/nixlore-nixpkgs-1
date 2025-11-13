From: "LorenzBischof" <LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umap: init at 3.4.0
Date: Thu, 13 Nov 2025 16:52:29 +0000
Message-ID: <413335.rc2524220093@nixpkgs.nixlore.dev>
In-Reply-To: <413335.rc2523857302@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev> <413335.rc2523857302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335#discussion_r2524220093
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-agnocomplete/default.nix b/pkgs/development/python-modules/django-agnocomplete/default.nix

Good catch. I added pytest to Agnocomplete. Most tests pass, but some fail. I would appreciate some help, because I am not very familiar with Python/Django.
