From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Thu, 26 Sep 2024 18:47:40 +0000
Message-ID: <343383.c2377685383@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#issuecomment-2377685383
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalekseev changes made as requested. I also got my branch up to date with master, however I noticed that a new PR made it's way into the update script that actually causes some errors when running it locally, those are unrelated to my changes. The updated script takes in some positional arguments that are not documented at all and passes an invalid flag to ```nix store``` namely ```--unpack``` that throws errors and results in hashes for browsers to be stripped and set to an empty string.
