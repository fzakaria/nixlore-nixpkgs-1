From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darwin.system_cmds: 735.50.6 -> 970.0.4
Date: Sun, 17 Mar 2024 02:14:47 +0000
Message-ID: <296321.r1941357561@nixpkgs.nixlore.dev>
In-Reply-To: <296321@nixpkgs.nixlore.dev>
References: <296321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296321#pullrequestreview-1941357561
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good. patch url shouldn't use `pull/x/commits` as that isn't stable.

following https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages checklist. `runHook` is missing from the phases. I don't think it is necessary for derivations which are just copying things, tho maybe those can just be a runcommand? tho it really doesn't matter.
