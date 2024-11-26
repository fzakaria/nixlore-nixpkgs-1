From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.torchrl
Date: Tue, 26 Nov 2024 19:49:24 +0000
Message-ID: <357403.c2501792218@nixpkgs.nixlore.dev>
In-Reply-To: <357403@nixpkgs.nixlore.dev>
References: <357403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357403#issuecomment-2501792218
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like tensorflow was updated to point to tensorflow-bin (https://github.com/NixOS/nixpkgs/pull/345658). This no longer has a build failure.
