From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.horizon-eda
Date: Mon, 02 Jun 2025 09:52:59 +0000
Message-ID: <412776.c2929756774@nixpkgs.nixlore.dev>
In-Reply-To: <412776@nixpkgs.nixlore.dev>
References: <412776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412776#issuecomment-2929756774
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just for context, i just came across this package while fixing something else. I do not need it and if its hard to support it i would recommend dropping it.

I really would miss this package ... I'm using this in mit CI/CD pipelines.

The maintainer already knows about the deprecation. Until it's fixed, I would mark this package broken.
https://github.com/horizon-eda/horizon/issues/809
