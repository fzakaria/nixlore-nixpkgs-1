From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Sat, 05 Apr 2025 11:43:01 +0000
Message-ID: <388939.c2780678188@nixpkgs.nixlore.dev>
In-Reply-To: <388939@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#issuecomment-2780678188
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthieuBarthel The aarch64 issue is a timeout during the startup, this is do to us using the `notify` job type. I've got no idea why this doesn't seam to effect x86, but ether way we can fix this by setting `TimeoutStartSec` to a higher value than the default 90 seconds.
