From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamtk: 6.16 -> 6.17
Date: Tue, 19 Dec 2023 14:39:07 +0000
Message-ID: <275354.r1789012973@nixpkgs.nixlore.dev>
In-Reply-To: <275354@nixpkgs.nixlore.dev>
References: <275354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275354#pullrequestreview-1789012973
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

* Changes reviewed.
* `clamtk` functionality tested (by opening the window and scanning a file and a directory).
* Man page viewed with `man --manpath="$(nix path-info ./nixpkgs#clamtk.man)/share/man" clamtk`.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
