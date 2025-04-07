From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions: drop 2.27 in favour of 2.28
Date: Mon, 07 Apr 2025 13:03:36 +0000
Message-ID: <396819.c2783268861@nixpkgs.nixlore.dev>
In-Reply-To: <396819@nixpkgs.nixlore.dev>
References: <396819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396819#issuecomment-2783268861
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.28 is based on 2.27 plus some header refactorings to make it easier to update packages linking against nix. So there is not much point in keeping both: https://nix.dev/manual/nix/2.28/release-notes/rl-2.28
