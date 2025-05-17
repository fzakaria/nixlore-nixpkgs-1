From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security: add landlock, yama, and bpf defaults
Date: Sat, 17 May 2025 03:57:45 +0000
Message-ID: <407748.c2888038288@nixpkgs.nixlore.dev>
In-Reply-To: <407748@nixpkgs.nixlore.dev>
References: <407748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407748#issuecomment-2888038288
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed, we had to set it separately and not use `types.uniq`. It seems like that's a flaw with `types.uniq` and how `default` works.
