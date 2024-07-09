From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: 24.1.1 -> 24.1.2
Date: Tue, 09 Jul 2024 04:37:15 +0000
Message-ID: <325718.r2164967754@nixpkgs.nixlore.dev>
In-Reply-To: <325718@nixpkgs.nixlore.dev>
References: <325718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325718#pullrequestreview-2164967754
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution! Please update the hashes too, currently this package doesn't build due to a hash mismatch. You can do this by using the update script, run this from the root of your nixpkgs: `nix-shell maintainers/scripts/update.nix --argstr package dbeaver-bin`. (you need to change the version back to an older one, otherwise the update script thinks its up-to-date and won't update the hashes)
