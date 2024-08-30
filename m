From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.twisted: 24.3.0 -> 24.7.0
Date: Fri, 30 Aug 2024 21:30:45 +0000
Message-ID: <335112.c2322364846@nixpkgs.nixlore.dev>
In-Reply-To: <335112@nixpkgs.nixlore.dev>
References: <335112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335112#issuecomment-2322364846
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python 2 version of `buildPythonPackage` doesn't support `optional-dependencies` outside of `passthru`.
