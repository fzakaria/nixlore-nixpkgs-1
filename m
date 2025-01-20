From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: add withGLES to passthru.tests
Date: Mon, 20 Jan 2025 09:54:41 +0000
Message-ID: <375156.c2601935938@nixpkgs.nixlore.dev>
In-Reply-To: <375156@nixpkgs.nixlore.dev>
References: <375156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375156#issuecomment-2601935938
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note for us for the future: as passthru tests are ignored by nixpkgs-review (but not by hydra), we might want to consider introducing a `zed-editor-gles` to `all-packages.nix` after all, so build issues with GLES will not be overlooked in review (as hydra will only run this test after merging)
