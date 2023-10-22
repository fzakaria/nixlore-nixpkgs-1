From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix --install-bootloader flag with systemd-run
Date: Sun, 22 Oct 2023 20:20:34 +0000
Message-ID: <262724.c1774189637@nixpkgs.nixlore.dev>
In-Reply-To: <262724@nixpkgs.nixlore.dev>
References: <262724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262724#issuecomment-1774189637
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There should definitely be a nixos test to test this regression and we should add it to the `tested` job to catch such regressions in the future

I added it. Not sure if I did everything correctly with the `tested` job, can you double check?
