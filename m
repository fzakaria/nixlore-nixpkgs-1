From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.scipy: use numpy.coreIncludeDir
Date: Mon, 09 Sep 2024 20:21:44 +0000
Message-ID: <340832.c2339014313@nixpkgs.nixlore.dev>
In-Reply-To: <340832@nixpkgs.nixlore.dev>
References: <340832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340832#issuecomment-2339014313
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `substituteInPlace` can be applied unconditionally, which is better anyway because it makes sure it still applies when matplotlib is updated.
