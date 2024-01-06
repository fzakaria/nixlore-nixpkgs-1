From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: reorganize everything, use common updater scripts, actually update
Date: Sat, 06 Jan 2024 23:43:00 +0000
Message-ID: <277526.c1879878789@nixpkgs.nixlore.dev>
In-Reply-To: <277526@nixpkgs.nixlore.dev>
References: <277526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277526#issuecomment-1879878789
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry to be a bother, I can't figure it out. I don't really understand how splicing impacts this override. I just get told that it is an unexpected argument. That derivation takes qt6Packages for example. Maybe I can remove qtwebengine from my own qt6Packages and then override that?
