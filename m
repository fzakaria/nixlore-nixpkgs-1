From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: explicitly start the targets we wait for
Date: Fri, 08 Nov 2024 23:05:02 +0000
Message-ID: <354629.c2465879796@nixpkgs.nixlore.dev>
In-Reply-To: <354629@nixpkgs.nixlore.dev>
References: <354629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354629#issuecomment-2465879796
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the problem is really that it's checking the _targets_, not the units.
