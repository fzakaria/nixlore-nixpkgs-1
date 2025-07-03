From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/frigate: frigate module forces nginx usage
Date: Thu, 03 Jul 2025 23:49:45 +0000
Message-ID: <422192.c3033960196@nixpkgs.nixlore.dev>
In-Reply-To: <422192@nixpkgs.nixlore.dev>
References: <422192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422192#issuecomment-3033960196
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What a bizarre architectural choice. I didn't realize they were patching nginx from source and deploying their custom solution in docker. I'm sure they had unique requirements for this use case but... just, damn.
