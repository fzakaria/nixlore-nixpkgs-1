From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: migrate code generation to use JSON
Date: Mon, 22 Jul 2024 09:01:34 +0000
Message-ID: <328272.c2242448610@nixpkgs.nixlore.dev>
In-Reply-To: <328272@nixpkgs.nixlore.dev>
References: <328272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328272#issuecomment-2242448610
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed, thanks.

This seems to work, but you need to remove line 81 in your script, which seems you added for testing purposes (I left a comment, but I don't know if you're properly notified)

EDIT: It looks like the setdiff() to determine the broken packages is not working properly either, as all packages are relisted as broken (but with a ".1" string appended to their names)
