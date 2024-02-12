From: "FrothyMarrow" <FrothyMarrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: fix build on darwin
Date: Mon, 12 Feb 2024 16:35:12 +0000
Message-ID: <288082.c1939100835@nixpkgs.nixlore.dev>
In-Reply-To: <288082@nixpkgs.nixlore.dev>
References: <288082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288082#issuecomment-1939100835
X-GitHub-Login: FrothyMarrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering MacOS isn't really XDG compliant, I believe it is not a good idea to add it to supported platforms even though the derivation builds. Having xdg-utils used in MacOS derivations does not make whole lot of sense either, as pointed out in the PR #285233, yet it broke more than one derivation because of people using it unknowingly, or perhaps because it is listed as "partially" supported on the xdg-utils wiki.
