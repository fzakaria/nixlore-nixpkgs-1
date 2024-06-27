From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.git: 2.23.0 -> 2.23.1 (hashes)
Date: Thu, 27 Jun 2024 18:21:16 +0000
Message-ID: <322977.c2195407803@nixpkgs.nixlore.dev>
In-Reply-To: <322977@nixpkgs.nixlore.dev>
References: <322977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322977#issuecomment-2195407803
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with missing toml11 https://github.com/NixOS/nix/commit/149d8eb8aa3bfdc4abebabaa97323dd4e1dd8db5

How should this be handled in common.nix? `atLeast223` would match the stable ver too.

EDIT: Did `  ] ++ lib.optionals (atLeast224 || lib.versionAtLeast version "pre20240626") [`
