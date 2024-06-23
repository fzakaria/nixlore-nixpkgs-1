From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: init at 5.3.0
Date: Sun, 23 Jun 2024 02:43:00 +0000
Message-ID: <317333.c2184401919@nixpkgs.nixlore.dev>
In-Reply-To: <317333@nixpkgs.nixlore.dev>
References: <317333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317333#issuecomment-2184401919
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please also remove the package from nodePackages

This is done. Removing that from nodePackages will break the neovim wrapper, so I updated it to use this new package. As such, it would be good if @teto or @figsoda can make sure that change is sufficient, as I haven't touched that wrapper before.
