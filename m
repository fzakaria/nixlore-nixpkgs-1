From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faiss: 1.7.4 -> 1.8.0
Date: Fri, 26 Jul 2024 20:13:19 +0000
Message-ID: <330191.c2253441940@nixpkgs.nixlore.dev>
In-Reply-To: <330191@nixpkgs.nixlore.dev>
References: <330191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330191#issuecomment-2253441940
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole expression needs to be refactored and maybe the pip-install bit moved into a separate derivation, but I'll do this refactoring some time later. Can't publish the logs for whisper and stuff because Nix only kept logs for the succeeding derivations (very smart)
