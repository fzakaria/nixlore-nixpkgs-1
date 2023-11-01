From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord-canary: error at startup
Date: Wed, 01 Nov 2023 21:51:43 +0000
Message-ID: <264888.c1789742418@nixpkgs.nixlore.dev>
In-Reply-To: <264888@nixpkgs.nixlore.dev>
References: <264888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264888#issuecomment-1789742418
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been getting it too. Did some basic checking by removing generated things in `~/.config/discordcanary` to see if that drifted, but it didn't change anything. If nobody has done it by the end of the day, I'll go ahead and bisect the changes.
