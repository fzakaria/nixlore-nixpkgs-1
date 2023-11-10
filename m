From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pillow-heif: fix build on darwin
Date: Fri, 10 Nov 2023 05:29:47 +0000
Message-ID: <266580.c1805124400@nixpkgs.nixlore.dev>
In-Reply-To: <266580@nixpkgs.nixlore.dev>
References: <266580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266580#issuecomment-1805124400
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! It used to work: https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.pillow-heif.aarch64-darwin but then something changed. Do you have an idea for why?

Is it just that some dependency changed the order they imported things, or something similar? Does it only affect the test?
