From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Sat, 23 Dec 2023 16:19:56 +0000
Message-ID: <276050.c1868324541@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#issuecomment-1868324541
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested to update flutter to 3.16.5 using this script and got this error:

The script is designed to run from the root of the nixpkgs repo.  Maybe I should change it..

> Just to be curious and learn more on nix, why don't you put a nix-shell of flake to run the update script.
Because it is a python script, it has dependencies at least on python3.

I think the convention in nixpkgs is to just make a script and reference it in passthru.updateScript
I don't really see why use a flake. No need for any inputs or a special shell. And not everyone uses flakes.
