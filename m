From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ups: shutdown UPS at host shutdown
Date: Sat, 28 Sep 2024 16:49:34 +0000
Message-ID: <344940.r2335302478@nixpkgs.nixlore.dev>
In-Reply-To: <344940@nixpkgs.nixlore.dev>
References: <344940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344940#pullrequestreview-2335302478
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't tested this yet, but it generally looks good.

Are there any risks to introducing this as a default for existing users? Should we put the `POWERDOWNFLAG` default behind a `stateVersion` check?
