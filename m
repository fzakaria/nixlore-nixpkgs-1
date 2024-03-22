From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.setuptools-dso: rename from setuptools_dso
Date: Fri, 22 Mar 2024 00:11:15 +0000
Message-ID: <297047.c2014085221@nixpkgs.nixlore.dev>
In-Reply-To: <297047@nixpkgs.nixlore.dev>
References: <297047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297047#issuecomment-2014085221
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can replace `nose2` with `pytestCheckHook`, I guess.

pytest is backwards compatible with unittest

You can use `pytestCheckHook` to run both
