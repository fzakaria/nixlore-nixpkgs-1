From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.13.0-3.24577.4 -> 4.13.0-3.25051.1
Date: Fri, 10 Jan 2025 07:49:58 +0000
Message-ID: <372476.c2581985981@nixpkgs.nixlore.dev>
In-Reply-To: <372476@nixpkgs.nixlore.dev>
References: <372476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372476#issuecomment-2581985981
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, the update is good, but do we really want to remove net6? The dependency is still there, just hidden in deps.json. WDYT @corngood @GGG-KILLER ?

The main reason was that we weren't getting the update script passthru anymore due to it
https://nixpkgs-update-logs.nix-community.org/roslyn-ls/

By (re)moving it, i think we will resolve that
