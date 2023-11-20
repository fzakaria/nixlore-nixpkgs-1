From: "carlthome" <carlthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copier: 8.1.0 -> 8.3.0
Date: Mon, 20 Nov 2023 15:52:04 +0000
Message-ID: <268738.c1819328900@nixpkgs.nixlore.dev>
In-Reply-To: <268738@nixpkgs.nixlore.dev>
References: <268738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268738#issuecomment-1819328900
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting

>ImportError: cannot import name 'AfterValidator' from 'pydantic'

at runtime with `nix run .#copier -- --version` so something is missing.
