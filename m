From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Sat, 08 Jun 2024 23:28:20 +0000
Message-ID: <317959.c2156224683@nixpkgs.nixlore.dev>
In-Reply-To: <317959@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#issuecomment-2156224683
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks once more, @mweinelt, very much appreciated! :pray:

I'm looking at `pkgs/top-level/nixpkgs-basic-release-checks.nix` which seems to be what is run as `release-checks`, but I'm not familiar with those aspects of nixpkgs. Can someone more knowledgable chime in on what changes in this PR could cause `release-checks` to be rebuilt?

@K900 would you be open to re-consider and potentially give your approval to the changes proposed here with 1 rebuild?
