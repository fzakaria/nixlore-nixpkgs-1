From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kernel: Module inclusion improvements
Date: Wed, 19 Mar 2025 00:15:41 +0000
Message-ID: <375975.c2734998141@nixpkgs.nixlore.dev>
In-Reply-To: <375975@nixpkgs.nixlore.dev>
References: <375975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375975#issuecomment-2734998141
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Targeting staging-next as I believe this will rebuild all nixos tests. It could target staging for that reason, but it would take longer to hit master that way. staging-next does not build nixos tests, meaning all nixos tests are rebuilt when staging-next is merged into master, making staging-next the ideal target for changes that only rebuild all nixos tests.
