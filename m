From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: init at 5.3.0
Date: Tue, 25 Jun 2024 08:38:03 +0000
Message-ID: <317333.c2188315178@nixpkgs.nixlore.dev>
In-Reply-To: <317333@nixpkgs.nixlore.dev>
References: <317333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317333#issuecomment-2188315178
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fidgetingbits about buildNpmPackage, you could ask on https://matrix.to/#/#nodejs:nixos.org or open an issue.

I got feedback from matrix and the missing bit was me not using `npmWorkspace` to specify the underlying neovim package. This simplifies things a bit too, which is nice. Should be good for another review.
