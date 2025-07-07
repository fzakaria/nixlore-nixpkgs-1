From: "valentinegb" <valentinegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp3: not available on darwin platform
Date: Mon, 07 Jul 2025 17:08:04 +0000
Message-ID: <411189.c3045956401@nixpkgs.nixlore.dev>
In-Reply-To: <411189@nixpkgs.nixlore.dev>
References: <411189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411189#issuecomment-3045956401
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@jtojnar](https://github.com/jtojnar) It might be helpful to mention that currently, `gimp`, which _is_ available on darwin, also crashes with the same error as the one in the comment you linked to when launched through the app on darwin.

I tested again, and I'll clarify that `open '[...]/Applications/GNU Image Manipulation Program.app'` works just fine but `'[...]/Applications/GNU Image Manipulation Program.app/Contents/MacOS/GNU Image Manipulation Program'` is what results in the error (where `[...]` is gimp's Nix store path).
