From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing fish and atuin via Nix on macOS - unknown command error when starting fish or running any commands
Date: Tue, 16 Jul 2024 23:52:29 +0000
Message-ID: <327750.c2232022629@nixpkgs.nixlore.dev>
In-Reply-To: <327750@nixpkgs.nixlore.dev>
References: <327750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327750#issuecomment-2232022629
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're missing the Nix paths in your fish env PATH. e.g. `/Users/foobar/.nix-profile/bin:/nix/var/nix/profiles/default/bin`
