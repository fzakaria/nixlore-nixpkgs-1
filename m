From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ansible_2_16: fix build, ansible_2_17: use correct version
Date: Wed, 12 Feb 2025 20:47:30 +0000
Message-ID: <381523.c2654808503@nixpkgs.nixlore.dev>
In-Reply-To: <381523@nixpkgs.nixlore.dev>
References: <381523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381523#issuecomment-2654808503
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Can we move the code out of all-packages?

This seems to be a python package that's being converted to an application. Initial idea was to use a generic.nix, but that wouldn't work for a python package in pkgs/development/python-modules

So I fear that's the best way to do it. I can change the replace to a regex so only src is being overriden.
