From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/96] haskellPackages: update stackage and hackage
Date: Mon, 01 Jan 2024 14:29:27 +0000
Message-ID: <272097.c1873350265@nixpkgs.nixlore.dev>
In-Reply-To: <272097@nixpkgs.nixlore.dev>
References: <272097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272097#issuecomment-1873350265
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl 
* remove from broken.yaml
* regenerate hackage-packages.nix
* sometimes this will pull in unrelated changes which had not been applied yet but that is generally fine. To reduce that effect use --fast for the regeneration script.
