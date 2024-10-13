From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: add ozone platform hint for wayland
Date: Sun, 13 Oct 2024 13:06:10 +0000
Message-ID: <335867.c2408972976@nixpkgs.nixlore.dev>
In-Reply-To: <335867@nixpkgs.nixlore.dev>
References: <335867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335867#issuecomment-2408972976
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some testing and it doesn't look like we can use `makeBinaryWrapper` due to #172583 (we need variable expansion at runtime to set the flag only for Wayland).
