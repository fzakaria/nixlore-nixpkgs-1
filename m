From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.setuptools-dso: rename from setuptools_dso
Date: Fri, 22 Mar 2024 01:15:24 +0000
Message-ID: <297047.c2014139618@nixpkgs.nixlore.dev>
In-Reply-To: <297047@nixpkgs.nixlore.dev>
References: <297047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297047#issuecomment-2014139618
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the lack of explanation. 
nose2 and pytest are both extensions to unittest, the standard python testing library, and as lucasew said, they are both compatible with unittest.
The upstream does not use the nose feature, so we do not need it and prefer to use pytestCheckHook for maintainability.

For example, unittest does not support disabling some tests, but pytest does, and we can disable them with pytestCheckHook and disabledTests.
