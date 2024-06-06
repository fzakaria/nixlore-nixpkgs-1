From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rewind-ai: init at 1.5284-15284.1-dcd0176-20240504
Date: Thu, 06 Jun 2024 11:25:17 +0000
Message-ID: <315953.c2152109413@nixpkgs.nixlore.dev>
In-Reply-To: <315953@nixpkgs.nixlore.dev>
References: <315953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315953#issuecomment-2152109413
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i am not sure, but i don't think there is a guarantee that the update script will run at the root of nixpkgs

I also did test the `updateScript` with your suggestions with `nix-shell ./maintainers/scripts/update.nix` and it works!
