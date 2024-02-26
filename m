From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/tests: drop LegacyStartCommand
Date: Mon, 26 Feb 2024 12:21:23 +0000
Message-ID: <291544.c1964021261@nixpkgs.nixlore.dev>
In-Reply-To: <291544@nixpkgs.nixlore.dev>
References: <291544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291544#issuecomment-1964021261
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @K900 do you think the dropping of OVMF.fd is too much of a breaking change that we should roll all or part of #284874 back?

The changes here are OK I think, there aren't that many direct dependencies for OVMF.
