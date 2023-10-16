From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kokkos: init at 4.1.00
Date: Mon, 16 Oct 2023 07:33:34 +0000
Message-ID: <261316.c1763893326@nixpkgs.nixlore.dev>
In-Reply-To: <261316@nixpkgs.nixlore.dev>
References: <261316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261316#issuecomment-1763893326
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out you don't need to add ``by-name`` packages to ``all-packages.nix`` unless you need to override.
