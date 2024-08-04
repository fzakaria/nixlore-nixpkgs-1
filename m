From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: init at 0.16.0
Date: Sun, 04 Aug 2024 23:08:03 +0000
Message-ID: <267239.c2267882055@nixpkgs.nixlore.dev>
In-Reply-To: <267239@nixpkgs.nixlore.dev>
References: <267239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267239#issuecomment-2267882055
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and formatted with nixfmt.

Anyway, the problem of the assets remains. It would be good to not dump on hydra/binary cache a 400 MB derivation of static files on every update. I haven't figured out how to discard it while at the time depending on it.
