From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove lib.mdDoc
Date: Tue, 16 Apr 2024 14:23:30 +0000
Message-ID: <303841.c2059222139@nixpkgs.nixlore.dev>
In-Reply-To: <303841@nixpkgs.nixlore.dev>
References: <303841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303841#issuecomment-2059222139
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this PR breaks nix-darwin.
It seems there are packages there that have not yet had the requisite maintenance.
