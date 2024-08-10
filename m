From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nodejs: use ninja for build
Date: Sat, 10 Aug 2024 17:49:08 +0000
Message-ID: <327653.c2282224871@nixpkgs.nixlore.dev>
In-Reply-To: <327653@nixpkgs.nixlore.dev>
References: <327653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327653#issuecomment-2282224871
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Uh, actually I think that was with `--option sandbox false`; I got my builds mixed up. Trying with the sandbox on instead.

Does Nix actually use `--option sandbox false` from command line? I though this setting has no effect unless set from `nix.conf` (and also needs `launchctl kickstart -k` for Nix daemon).
