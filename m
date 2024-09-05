From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: fix advanced-git-search-nvim override
Date: Thu, 05 Sep 2024 09:55:11 +0000
Message-ID: <339742.c2331101768@nixpkgs.nixlore.dev>
In-Reply-To: <339742@nixpkgs.nixlore.dev>
References: <339742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339742#issuecomment-2331101768
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for adding the check. `nixpkgs-review pr 339742` fails though. Probably because the plugin needs to call those freaking `setup` function or because it cant find a dependency. Depending on your motivation let's fix (maybe nvimRequireCheck is easier to run) or get rid of the check.
