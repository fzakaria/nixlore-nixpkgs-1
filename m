From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umap: init at 3.4.0
Date: Fri, 14 Nov 2025 09:12:29 +0000
Message-ID: <413335.rc2526612691@nixpkgs.nixlore.dev>
In-Reply-To: <413335.patch.ee9e18e982b8@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev> <413335.patch.ee9e18e982b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335#discussion_r2526612691
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-agnocomplete/default.nix b/pkgs/development/python-modules/django-agnocomplete/default.nix

You probably need to add `__darwinAllowLocalNetworking = true;` for the tests to work on Darwin, since local networking is disabled by default in the sandbox.
