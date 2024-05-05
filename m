From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddnet 18.1 -> 18.2 (plus one patch to workaround a libcurl problem)
Date: Sun, 05 May 2024 20:07:39 +0000
Message-ID: <309360.c2094932728@nixpkgs.nixlore.dev>
In-Reply-To: <309360@nixpkgs.nixlore.dev>
References: <309360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309360#issuecomment-2094932728
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same problem. Should we maybe directly patch curl? This commit is enough https://github.com/curl/curl/commit/b30d694a027eb771c02a3db0dee0ca03ccab7377
