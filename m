From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracula-theme: unstable-2024-03-13 -> unstable-2024-03-31
Date: Sun, 07 Apr 2024 14:56:28 +0000
Message-ID: <302135.c2041496822@nixpkgs.nixlore.dev>
In-Reply-To: <302135@nixpkgs.nixlore.dev>
References: <302135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302135#issuecomment-2041496822
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I realise this has already been merged so perhaps this isn't the best place to ask, but is there a reason we're updating this package to the latest git commit every week?

Since they haven't made a release since Feb 24, 2023? If you want to stop the bot from doing these automated updates, add the comment `# nixpkgs-update: no auto update` to `default.nix`.
