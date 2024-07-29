From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i2pd: fix warning
Date: Mon, 29 Jul 2024 23:15:30 +0000
Message-ID: <330931.c2257165819@nixpkgs.nixlore.dev>
In-Reply-To: <330931@nixpkgs.nixlore.dev>
References: <330931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330931#issuecomment-2257165819
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that on Matrix, @K900 mentioned that this was missed in https://github.com/NixOS/nixpkgs/pull/318872, so ping @hraban. I guess it's hard not to miss this, because there's no easy way to evaluate all code, and there's no simple regex that would highlight this without evaluation.

@K900 I hope at least the warning made it easy to find? :sweat_smile:
