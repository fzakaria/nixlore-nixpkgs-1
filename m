From: "landure" <landure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Eval failure: postgrey socket options
Date: Thu, 16 Oct 2025 08:15:18 +0000
Message-ID: <263479.c3409729074@nixpkgs.nixlore.dev>
In-Reply-To: <263479@nixpkgs.nixlore.dev>
References: <263479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263479#issuecomment-3409729074
X-GitHub-Login: landure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like a fix to this too. While an easy "fix" is to use a simple `lib.types.attrs` , having `oneOf` working properly with submodules would enable describing complex use-cases in nix
