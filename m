From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgs.formats.hocon` emits `include` statements without a new-line
Date: Tue, 23 Jul 2024 16:50:33 +0000
Message-ID: <329448.c2245746310@nixpkgs.nixlore.dev>
In-Reply-To: <329448@nixpkgs.nixlore.dev>
References: <329448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329448#issuecomment-2245746310
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a result of trying to make the generator output as minified output as allowed by the java hocon spec. But if it's not parsable by scala, then I support fixing it up.
