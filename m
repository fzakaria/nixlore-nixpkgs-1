From: "cbergqvist" <cbergqvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sparrow : 1.8.4 -> 1.9.0
Date: Thu, 02 May 2024 18:35:13 +0000
Message-ID: <303393.r2036582594@nixpkgs.nixlore.dev>
In-Reply-To: <303393@nixpkgs.nixlore.dev>
References: <303393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303393#pullrequestreview-2036582594
X-GitHub-Login: cbergqvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ACK de1719e41a719e4043fefa4eb370f5677d632e79!

Tested by checking out @emmanuelrosa's branch and applying to own system, running Sparrow and verifying that the about dialog reads 1.9.0.

Used `gpg --import pkgs/applications/blockchains/sparrow/publickey.asc` to check key file and confirmed that it is from the upstream/application developer, Craig Raw.

(Was actually attempting to run the previous update.sh today to see if I could update locally, but ran into issues. Great to see there was already a PR considering the Samourai situation).

Reviewed-by: cbergqvist <cbergqvist@users.noreply.github.com>
