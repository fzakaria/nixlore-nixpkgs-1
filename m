From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: prevent install phase from touching files outside of Nix store
Date: Wed, 15 May 2024 13:50:46 +0000
Message-ID: <311918.c2112600776@nixpkgs.nixlore.dev>
In-Reply-To: <311918@nixpkgs.nixlore.dev>
References: <311918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311918#issuecomment-2112600776
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have the Nix build sandbox disabled? If not may be a Nix bug here as well.
