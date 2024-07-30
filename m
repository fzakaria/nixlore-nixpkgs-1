From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't restore Mealie backup
Date: Tue, 30 Jul 2024 06:55:50 +0000
Message-ID: <325391.c2257604891@nixpkgs.nixlore.dev>
In-Reply-To: <325391@nixpkgs.nixlore.dev>
References: <325391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325391#issuecomment-2257604891
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@poperigby It's caused because of the ugly `PROJECT_DIR = Path(__file__).parent.parent.parent` lines.
I'm working on a PR that will substitute all of these for the installation path in the nix store, this should do the trick hopefully.
