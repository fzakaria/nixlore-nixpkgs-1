From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bonsaid: init
Date: Thu, 19 Dec 2024 14:32:00 +0000
Message-ID: <347818.r2514949631@nixpkgs.nixlore.dev>
In-Reply-To: <347818@nixpkgs.nixlore.dev>
References: <347818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347818#pullrequestreview-2514949631
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module seems to work, but I've found a couple of issues with the manual.
I've also had to use nix-shell to get `bonsaictl` binary for testing, is this fine to not have it in `environment.systemPackages`?
