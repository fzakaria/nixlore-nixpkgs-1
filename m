From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] amp-cli: rewrite using writeShellApplication
Date: Sun, 08 Feb 2026 17:50:29 +0000
Message-ID: <422339.c3867740799@nixpkgs.nixlore.dev>
In-Reply-To: <422339@nixpkgs.nixlore.dev>
References: <422339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422339#issuecomment-3867740799
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We’d be better off removing the package than merging this, as it makes it a non-deterministic script that modifies things in a users home directory. I think there’s no chance this gets merged, as shown by its lack of merging over 6 months later. If users don’t want to wait on the few days for nixpkgs they can run these npx commands themselves and don’t need a wrapper script in nixpkgs.
