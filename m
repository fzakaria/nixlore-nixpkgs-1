From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated the version variable in default.nix
Date: Fri, 23 Feb 2024 04:27:21 +0000
Message-ID: <290750.r1897358228@nixpkgs.nixlore.dev>
In-Reply-To: <290750@nixpkgs.nixlore.dev>
References: <290750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290750#pullrequestreview-1897358228
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please target release-23.11 instead of nixos-23.11 for backporting.

Also, updating `version` without changing `hash` would not give you the desired version. It would be more correct to do automatic backports on existing PRs by adding the `backport release-23.11` labels.
