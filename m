From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.mkDerivation: `passthru` attributes for executables, testExecutables and benchExecutables
Date: Mon, 27 May 2024 16:28:51 +0000
Message-ID: <315129.c2133803487@nixpkgs.nixlore.dev>
In-Reply-To: <315129@nixpkgs.nixlore.dev>
References: <315129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315129#issuecomment-2133803487
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a fair point about individual derivations for components.

I suppose the only option to address code size concerns for this feature would be to put it behind a CLI flag.
