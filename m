From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.leetcode-nvim: init at 2024-06-27
Date: Thu, 19 Sep 2024 06:27:44 +0000
Message-ID: <340378.c2360097989@nixpkgs.nixlore.dev>
In-Reply-To: <340378@nixpkgs.nixlore.dev>
References: <340378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340378#issuecomment-2360097989
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like dependencies are not transitive: `telescope-nvim` has `plenary-nvim` as a dependency, but `leetcode-nvim` won't see it (despite it having `telescope-nvim` as a dependency).

cc @teto (I have been pinging you a lot lately, sorry for that)
