From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spamton-shimeji: init at 1.05-unstable-2022-10-21
Date: Mon, 28 Apr 2025 09:26:04 +0000
Message-ID: <363859.r2798662398@nixpkgs.nixlore.dev>
In-Reply-To: <363859@nixpkgs.nixlore.dev>
References: <363859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363859#pullrequestreview-2798662398
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

it is quite unstable, but works ok if spawning only a few. tested on xfce, plasma6 x11 and kde plasma6 wayland (buggy)

incase it is helpful for anyone `kill -9 $(ps aux | grep spamton | head -1 | awk '{printf $2}')`

Reviewed-by: phanirithvij <phanirithvij@users.noreply.github.com>
