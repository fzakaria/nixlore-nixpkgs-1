From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] neovim-node-client: init at 5.3.0
Date: Tue, 03 Dec 2024 01:12:58 +0000
Message-ID: <361286.c2513324283@nixpkgs.nixlore.dev>
In-Reply-To: <361286@nixpkgs.nixlore.dev>
References: <361286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361286#issuecomment-2513324283
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is technically a small breaking change by removing `nodePackages.neovim`
but that package should only be used by neovim wrappers. 
and it'll save having to keep checks around for 6+ months in nixCats, nixvim, mnw... etc. as they all currently work with the new name
