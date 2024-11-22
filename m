From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.bash_env: init at 0.13.0
Date: Fri, 22 Nov 2024 13:45:00 +0000
Message-ID: <343036.c2493804251@nixpkgs.nixlore.dev>
In-Reply-To: <343036@nixpkgs.nixlore.dev>
References: <343036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343036#issuecomment-2493804251
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I submitted a PR for the `bash-env-json` package #358140

Once merged it can be used with the bash-env-nushell (module) to implement a `programs.nushell` NixOS module.

0.9.1 can't process files that set PATH to something that has no required binaries. But it will work on files like `/etc/profiles/per-user/nix/etc/profile.d/hm-session-vars.sh` so `home-manager` can start implementing nushell support with 0.9.1

0.9.2 is coming soon with a fix: #358950

After that a `nushell` NixOS module will also be possible.
