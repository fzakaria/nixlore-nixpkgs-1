From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages: get rid of uses of nose
Date: Mon, 29 Jul 2024 15:18:09 +0000
Message-ID: <326513.c2256220241@nixpkgs.nixlore.dev>
In-Reply-To: <326513@nixpkgs.nixlore.dev>
References: <326513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326513#issuecomment-2256220241
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [lockfile](http://git.openstack.org/cgit/openstack/pylockfile) is no longer maintained.


Apache airflow depends on it tho:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/apache-airflow/python-package.nix
