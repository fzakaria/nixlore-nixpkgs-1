From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVars: init
Date: Tue, 06 Aug 2024 21:44:19 +0000
Message-ID: <301350.c2272203969@nixpkgs.nixlore.dev>
In-Reply-To: <301350@nixpkgs.nixlore.dev>
References: <301350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301350#issuecomment-2272203969
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t know if I like the name `replaceInPath` but I like that it is short and relatively snappy. “Use `replaceAllVarsInPath`, not `substituteAll`” feels like an unforced error in terms of “marketing”. Ideally we would somehow give it a name that is even nicer and more appealing than `substituteAll`. `replaceVars`?
