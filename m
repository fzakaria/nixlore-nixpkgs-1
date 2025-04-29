From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Tue, 29 Apr 2025 11:36:37 +0000
Message-ID: <400351.r2803073014@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#pullrequestreview-2803073014
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have further discussed my idea from https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2827478701 in #402298. If we continue down that path, the idea would be to entirely remove those `pkgsXXX` sets eventually. As such, I'm not sure about introducing another config option that then becomes useless later.
