From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imsprog: init at 1.3.2; nixos/programs/imsprog: init
Date: Sat, 16 Mar 2024 18:35:34 +0000
Message-ID: <291442.c2002081745@nixpkgs.nixlore.dev>
In-Reply-To: <291442@nixpkgs.nixlore.dev>
References: <291442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291442#issuecomment-2002081745
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I removed `strictDeps = true` flag because it breaks `IMSProg_database_update` script (shebangs will not be patched)

It should be worked around - or at least documented.
