From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surge-XT: 1.2.3 -> 1.3.1
Date: Mon, 18 Mar 2024 14:41:35 +0000
Message-ID: <286967.c2004105197@nixpkgs.nixlore.dev>
In-Reply-To: <286967@nixpkgs.nixlore.dev>
References: <286967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286967#issuecomment-2004105197
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon basically remove the `leaveDotGit` and the git dependency, and update the hash. Git is only used to fetch one skin (the external repo listed in the cmake file contains many more skins, but surge pins an old version containing a single skin) that might not be very helpful anyway… or if you  want to preserve the skin, you can also manually install that skin by just fetching it and copying it in the right folder at the end in `$out/share/surge-xt/skins/`.
