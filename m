From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.hardcaml: init at v0.17
Date: Fri, 09 Jan 2026 22:01:29 +0000
Message-ID: <337528.c3730712096@nixpkgs.nixlore.dev>
In-Reply-To: <337528@nixpkgs.nixlore.dev>
References: <337528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337528#issuecomment-3730712096
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not too well versed in the Jane street packaging so I would love @vbgl to shime in.

thanks for following up.

> But the commit and PR should be `ocamlPackages.hardcaml: init at v0.17`

two additional `ocamlPackage`s are required for `hardcaml`, each has an
appropriately named commit. I figured putting them under a single PR would make
review easier, but I'll open two more if that's preferred.
