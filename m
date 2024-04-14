From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord fails to start
Date: Sun, 14 Apr 2024 04:00:44 +0000
Message-ID: <303157.c2053890232@nixpkgs.nixlore.dev>
In-Reply-To: <303157@nixpkgs.nixlore.dev>
References: <303157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303157#issuecomment-2053890232
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try nuking (or less destructively, renaming) `.config/{discord,discordptb,discordcanary}` so it generates the directory from scratch, and see if it still does it. Discord keeps a frustratingly large amount of state,
