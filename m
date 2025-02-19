From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nixos/profiles/hardened: add disable option
Date: Wed, 19 Feb 2025 17:14:06 +0000
Message-ID: <379181.c2669269277@nixpkgs.nixlore.dev>
In-Reply-To: <379181@nixpkgs.nixlore.dev>
References: <379181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379181#issuecomment-2669269277
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @felbinger that was not the smartest idea to add the module to the module list if we still have the enable option that defaults to true....

Yea, now I see the problem. Sorry...
