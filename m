From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 13:28:56 +0000
Message-ID: <324127.c2282761875@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2282761875
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> adding the default environment to the environment config option causes the manual to fail, what should be done here?

The usual cause is using `options` or `config` in a `default` value, which necessitates setting `defaultText = lib.literalExpression "..."`, but details will depend on the actual cause if it comes up again.
