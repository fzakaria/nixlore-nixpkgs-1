From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create ansible gendoc
Date: Mon, 15 Jul 2024 14:53:56 +0000
Message-ID: <327352.rc1677965808@nixpkgs.nixlore.dev>
In-Reply-To: <327352.patch.c8f8f51f493b@nixpkgs.nixlore.dev>
References: <327352@nixpkgs.nixlore.dev> <327352.patch.c8f8f51f493b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327352#discussion_r1677965808
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-gendoc/default.nix b/pkgs/development/python-modules/ansible-gendoc/default.nix

If the package is to be used as command line tool, not python module, it should be placed in pkgs/by-name.
