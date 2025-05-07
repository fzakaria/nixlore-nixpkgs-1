From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/i18n: non UTF-8 locales are broken
Date: Wed, 07 May 2025 01:21:16 +0000
Message-ID: <404758.c2856750625@nixpkgs.nixlore.dev>
In-Reply-To: <404758@nixpkgs.nixlore.dev>
References: <404758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404758#issuecomment-2856750625
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the magic to add `/UTF-8` at the end of locales was what caused this. Users should be specifying their locales explicitly.
