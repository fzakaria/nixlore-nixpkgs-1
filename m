From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.scfg: init at 0.5
Date: Fri, 20 Jun 2025 13:54:44 +0000
Message-ID: <417260.c2991733767@nixpkgs.nixlore.dev>
In-Reply-To: <417260@nixpkgs.nixlore.dev>
References: <417260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417260#issuecomment-2991733767
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you testing that?

~~~
NIX_PATH=… nix-shell -p ocaml-ng.ocamlPackages.findlib ocaml-ng.ocamlPackages.scfg --run 'ocamlfind query -r scfg'
~~~
