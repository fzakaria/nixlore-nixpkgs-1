From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-local: init at 0.18.2
Date: Thu, 04 Jul 2024 00:31:28 +0000
Message-ID: <323981.r2157689311@nixpkgs.nixlore.dev>
In-Reply-To: <323981@nixpkgs.nixlore.dev>
References: <323981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323981#pullrequestreview-2157689311
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this is not a library but an application, so please use `buildPythonApplication` and put it on `pkgs/by-name/te/terraform-local/package.nix` instead.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function-buildpythonapplication-function
