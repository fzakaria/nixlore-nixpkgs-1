From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidpython2: init at 2.1.0
Date: Tue, 25 Jun 2024 18:15:37 +0000
Message-ID: <305753.rc1653317619@nixpkgs.nixlore.dev>
In-Reply-To: <305753.rc1646755343@nixpkgs.nixlore.dev>
References: <305753@nixpkgs.nixlore.dev> <305753.rc1646755343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305753#discussion_r1653317619
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solidpython2/default.nix b/pkgs/development/python-modules/solidpython2/default.nix

I am not really an expert in this. But perhaps if it's considered as an optional dependency, it can be declared using `withOpenSCAD ? false`, and then added via `lib.optional` to `propagatedBuildInputs`.
