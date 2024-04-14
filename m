From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castero: init at 0.9.5
Date: Sun, 14 Apr 2024 06:49:28 +0000
Message-ID: <303771.c2053935318@nixpkgs.nixlore.dev>
In-Reply-To: <303771@nixpkgs.nixlore.dev>
References: <303771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303771#issuecomment-2053935318
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the package should use the [category hierarchy](https://github.com/NixOS/nixpkgs/blob/cc109e13b23202805a3420bf72ba3f8db4fb999f/pkgs/README.md#category-hierarchy), right? This way the `with python3.pkgs; [ ... ]` expressions wouldn't be necessary...

this is only necessary for python modules, for applications `by-name` hierarchy is fine
