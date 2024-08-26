From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] invidious: 2.20240427 -> 2.20240825.2
Date: Mon, 26 Aug 2024 20:51:50 +0000
Message-ID: <337338.c2311072298@nixpkgs.nixlore.dev>
In-Reply-To: <337338@nixpkgs.nixlore.dev>
References: <337338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337338#issuecomment-2311072298
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah good catch! found the reason why the update script was broken and fixed it here: https://github.com/999eagle/nixpkgs/commit/d007ff800776ad8a9105c92843b50eb935592693

feel free to pull in that commit and run the script for this pr (this will also update the shards.nix file to match what is expected by invidious)
