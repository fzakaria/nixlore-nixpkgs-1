From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python fix venv
Date: Thu, 02 Oct 2025 18:31:18 +0000
Message-ID: <358823.c3362476160@nixpkgs.nixlore.dev>
In-Reply-To: <358823@nixpkgs.nixlore.dev>
References: <358823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358823#issuecomment-3362476160
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any way forward with this?

To basically may be of any help I would have to understand why a `.../bin/python -m venv ...` will pick up the wrong python currently?

-  Is it simply because the executable called by the wrapper is the "raw" python executable which is not the one we want in the venv right?

And this solution proposes what exactly?
