From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-unroll: init at 0-unstable-2024-11-04
Date: Thu, 30 Jan 2025 22:59:09 +0000
Message-ID: <377968.c2625789860@nixpkgs.nixlore.dev>
In-Reply-To: <377968@nixpkgs.nixlore.dev>
References: <377968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377968#issuecomment-2625789860
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure, since it is a special nix-shell thing on the second line. `patchShebangs` would have to check it specifically, which it does not at the moment.
