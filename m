From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/php: use buildComposerProject2
Date: Mon, 10 Feb 2025 21:57:23 +0000
Message-ID: <380989.c2649334004@nixpkgs.nixlore.dev>
In-Reply-To: <380989@nixpkgs.nixlore.dev>
References: <380989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380989#issuecomment-2649334004
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you swap `buildComposerProject` to point to `buildComposerProject2` user builds will fail with hash mismatch. I would probably just go with a deprecation warning.

I'm not sure if we have to wait with doc updates here as it would be better to point people to the new version for new derivations.
