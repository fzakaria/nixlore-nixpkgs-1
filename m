From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.quarto-nvim: add dependencies
Date: Fri, 08 Nov 2024 23:33:13 +0000
Message-ID: <354634.c2465899796@nixpkgs.nixlore.dev>
In-Reply-To: <354634@nixpkgs.nixlore.dev>
References: <354634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354634#issuecomment-2465899796
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We usually don't add optional dependencies, even if they are listed as required, but sure

I do agree, but being able to run `require('foo')` without a dependency doesn't mean that it is not a required dependency.
Maybe as soon as you try to use the plugin, it will crash if the dependency is missing.
This is why I refer to the documentation in this case. Although it is true than in many cases, the install section of plugins' READMEs also list the non-required dependencies.

Ideally, one would have to check in the code whether the dependency is required or not.
