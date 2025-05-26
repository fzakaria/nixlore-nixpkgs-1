From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/all-packages.nix: add cc & ccChooser
Date: Mon, 26 May 2025 05:07:27 +0000
Message-ID: <409851.c2908540967@nixpkgs.nixlore.dev>
In-Reply-To: <409851@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851#issuecomment-2908540967
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What makes the host/target platforms wrong for it to be used? I see it just needing to be pulled in like `stdenv`. We could have a `cc` and `ccTarget`. `cc` itself is meant to go from build -> target while `ccTarget` runs on the target.
