From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `steam-run` fails to start Team Fortress 2 dedicated server (regression)
Date: Tue, 17 Sep 2024 12:48:10 +0000
Message-ID: <342481.c2355663974@nixpkgs.nixlore.dev>
In-Reply-To: <342481@nixpkgs.nixlore.dev>
References: <342481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342481#issuecomment-2355663974
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`app_set_config` only has presets, basically. This is only really used for Half-Life 1 mods (Counter-Strike 1.6, etc.), which all use the base installation of Half-Life 1 & apply this so-called config to it to set the mod. You can't use it to set arguments, to my understanding.
