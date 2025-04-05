From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sat, 05 Apr 2025 19:53:03 +0000
Message-ID: <287923.r2744974722@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#pullrequestreview-2744974722
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`gendeepINI` doesn't need type annotations, as `mkKeyValue` is a standard attribute and should be documented elsewhere, similarly with `toINI`, especially given that the `gendeepINI` function has no public API.
