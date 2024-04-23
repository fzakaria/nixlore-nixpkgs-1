From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.kserve: init at 0.12.1
Date: Tue, 23 Apr 2024 12:41:49 +0000
Message-ID: <304646.rc1576187360@nixpkgs.nixlore.dev>
In-Reply-To: <304646.rc1575052810@nixpkgs.nixlore.dev>
References: <304646@nixpkgs.nixlore.dev> <304646.rc1575052810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304646#discussion_r1576187360
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timing-asgi/default.nix b/pkgs/development/python-modules/timing-asgi/default.nix

You are right.
Unfortunately, the tests can't run because the required dependency `asynctest` is "not supported by python 3.11" :')
