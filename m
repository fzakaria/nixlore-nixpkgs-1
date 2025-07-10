From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: builtins.fromJSON (builtins.readFile X) -> lib.importJSON
Date: Thu, 10 Jul 2025 08:21:59 +0000
Message-ID: <423270.c3056275738@nixpkgs.nixlore.dev>
In-Reply-To: <423270@nixpkgs.nixlore.dev>
References: <423270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423270#issuecomment-3056275738
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please split the changes to the `ci/` folder - we want to backport *all* changes in there to ease any other backports we do. That's why the label is added automatically...
