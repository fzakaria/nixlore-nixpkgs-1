From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `flutterPackages-source.*.engine`: don't remove `gen`
Date: Thu, 28 Nov 2024 06:51:30 +0000
Message-ID: <359123.r2466775424@nixpkgs.nixlore.dev>
In-Reply-To: <359123@nixpkgs.nixlore.dev>
References: <359123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359123#pullrequestreview-2466775424
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds as expected, derivations are < 1GB which is less than the Hydra limit.

Reviewed-by: RossComputerGuy <RossComputerGuy@users.noreply.github.com>
