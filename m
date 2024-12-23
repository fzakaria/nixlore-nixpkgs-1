From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich-public-proxy: init at 1.5.4, nixos/immich-public-proxy: init module
Date: Mon, 23 Dec 2024 19:43:48 +0000
Message-ID: <362907.c2560216509@nixpkgs.nixlore.dev>
In-Reply-To: <362907@nixpkgs.nixlore.dev>
References: <362907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362907#issuecomment-2560216509
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, `immich` build seems to have been broken by https://github.com/NixOS/nixpkgs/pull/361878 (fc9c33366b98). The module test passed on the updated version _before_ I rebased, at least.
