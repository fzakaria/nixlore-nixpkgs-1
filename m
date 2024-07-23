From: "jrbp" <jrbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python312Packages.pykeepass missing runtime dependency (github tag issue upstream?)
Date: Tue, 23 Jul 2024 03:07:42 +0000
Message-ID: <329259.c2244163690@nixpkgs.nixlore.dev>
In-Reply-To: <329259@nixpkgs.nixlore.dev>
References: <329259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329259#issuecomment-2244163690
X-GitHub-Login: jrbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my purposes this is a functional fix (I can use keepmenu). Though in case it's useful to anyone:

1. This still installs some commit from pykeepass v4.0.7 as the git tag v4.1.0 in the pykeepass repo does not currently point to 4.1.0 code.
2.  Versions of pykeepass containing https://github.com/libkeepass/pykeepass/pull/392 (such as the v4.0.8 tag of the pykeepass repo) shouldn't need the setuptools dependency for python >3.8.
