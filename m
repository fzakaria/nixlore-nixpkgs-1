From: "slam-bert" <slam-bert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmg: init at 0.5.4
Date: Thu, 11 Jan 2024 00:58:39 +0000
Message-ID: <279958.c1886016316@nixpkgs.nixlore.dev>
In-Reply-To: <279958@nixpkgs.nixlore.dev>
References: <279958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279958#issuecomment-1886016316
X-GitHub-Login: slam-bert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @bachp!

I wasn't able to squash the commits (much to my frustration), so I instead decided to rollback my fork to before the commits and create a new commit. I made sure to move the `default.nix` file to `by-name`, as you recommended.

EDIT: I've also updated the `default.nix` file to include `mainProgram` and updated `platform` to `platforms.linux`.

If any other changes are needed, please let me know!
