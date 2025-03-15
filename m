From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages/vimPlugins: update on 2024-09-16
Date: Sat, 15 Mar 2025 14:08:48 +0000
Message-ID: <342196.c2726578230@nixpkgs.nixlore.dev>
In-Reply-To: <342196@nixpkgs.nixlore.dev>
References: <342196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342196#issuecomment-2726578230
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, this merge broke `lua.tests.checkPropagatedBuildInputs` (and the same with luajit)

Thanks, looks like we coded a check for a dependency that was removed with the rest.nvim bump. will update soon.
