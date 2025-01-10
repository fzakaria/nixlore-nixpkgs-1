From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 4.13.0-3.24577.4 -> 4.13.0-3.25051.1
Date: Fri, 10 Jan 2025 07:42:52 +0000
Message-ID: <372476.c2581976473@nixpkgs.nixlore.dev>
In-Reply-To: <372476@nixpkgs.nixlore.dev>
References: <372476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372476#issuecomment-2581976473
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the update is good, but do we really want to remove net6?
The dependency is still there, just hidden in deps.json.
WDYT @corngood @GGG-KILLER ?
