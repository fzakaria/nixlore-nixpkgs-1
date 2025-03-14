From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: Local documentation shows status code 404
Date: Fri, 14 Mar 2025 17:08:43 +0000
Message-ID: <389787.c2725274758@nixpkgs.nixlore.dev>
In-Reply-To: <389787@nixpkgs.nixlore.dev>
References: <389787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389787#issuecomment-2725274758
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, that shouldn't be too bad. It doesn't look like the documentation is ending up in the incus package currently though, so that'll need to be fixed. Then we can set `INCUS_DOCUMENTATION` in the incus.nix module.
