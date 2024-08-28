From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Wed, 28 Aug 2024 09:43:02 +0000
Message-ID: <325630.c2314840286@nixpkgs.nixlore.dev>
In-Reply-To: <325630@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#issuecomment-2314840286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. You **may** consider to use override to cover some Attr in `pkgs/development/libraries/itk` , rather than recreate a package . (maybe you could use it's generate.nix file ?, I not sure)

That would be nice but the files are already pretty different and maintaining backwards compatibility might be a pain in the future.
