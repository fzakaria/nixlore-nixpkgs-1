From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages/vimPlugins: update on 2024-09-16
Date: Sat, 15 Mar 2025 11:27:55 +0000
Message-ID: <342196.c2726460265@nixpkgs.nixlore.dev>
In-Reply-To: <342196@nixpkgs.nixlore.dev>
References: <342196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342196#issuecomment-2726460265
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this merge broke `lua.tests.checkPropagatedBuildInputs`  (and the same with luajit)
