From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.agitator-nvim: init at 2024-03-17
Date: Sat, 18 Jan 2025 00:35:09 +0000
Message-ID: <322762.c2599416811@nixpkgs.nixlore.dev>
In-Reply-To: <322762@nixpkgs.nixlore.dev>
References: <322762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322762#issuecomment-2599416811
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Strange, built ok locally. Done.

There have been a fair bit of changes to infrastructure since this was created, so there are additional checks that get run to see if a plugin will be able to be used properly when installed. If you are still based on the original master branch when this was created, it would build because those checks don't get run.
