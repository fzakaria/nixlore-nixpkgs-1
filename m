From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.glib: don't depend on elfutils
Date: Fri, 22 Mar 2024 22:03:39 +0000
Message-ID: <298177.c2015999056@nixpkgs.nixlore.dev>
In-Reply-To: <298177@nixpkgs.nixlore.dev>
References: <298177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298177#issuecomment-2015999056
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the deal with elfutils not working when statically compiled, anyway? What about this library requires dynamic loading of itself?

The comment in elfutils/default.nix links to https://lists.fedorahosted.org/pipermail/elfutils-devel/2014-November/004223.html.
