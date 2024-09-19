From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: revert default to 2.18 for now
Date: Thu, 19 Sep 2024 13:56:14 +0000
Message-ID: <343032.c2361060870@nixpkgs.nixlore.dev>
In-Reply-To: <343032@nixpkgs.nixlore.dev>
References: <343032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343032#issuecomment-2361060870
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like the `simpleUefiSystemdBoot` test is another thing that should go in the Nix `passthru` pile (though given that it’s flaky it might not help that much).

I am not so sure about that. It could be any nixos configuration causing this really.
