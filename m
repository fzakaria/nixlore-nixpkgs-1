From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.scfg: init at 0.5
Date: Fri, 20 Jun 2025 14:40:45 +0000
Message-ID: <417260.c2991878939@nixpkgs.nixlore.dev>
In-Reply-To: <417260@nixpkgs.nixlore.dev>
References: <417260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417260#issuecomment-2991878939
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also look at the META file:

> requires = "bos fmt fpath menhirLib prelude sedlex"

or at the dune-package file:

>  (requires bos fmt fpath menhirLib prelude sedlex)
