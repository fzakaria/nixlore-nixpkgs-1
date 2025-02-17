From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-manager: init at 1.5.2
Date: Mon, 17 Feb 2025 01:35:43 +0000
Message-ID: <372403.c2661764388@nixpkgs.nixlore.dev>
In-Reply-To: <372403@nixpkgs.nixlore.dev>
References: <372403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372403#issuecomment-2661764388
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     # Replace vendored DepotDownloader
>     ln -sf "${lib.getExe depotdownloader}" $out/opt/BSManager/resources/assets/scripts/DepotDownloader

This is the only change we can't do. BSM has a custom depotdownloader. I was talking with the Linux dev and tried doing this myself and it just doesn't work, they've changed how it outputs things. So it has to be the vendored version rather than the one in nixpkgs
