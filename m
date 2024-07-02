From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/scion: use RuntimeDirectory instead of StateDirectory
Date: Tue, 02 Jul 2024 11:44:52 +0000
Message-ID: <323200.c2202940690@nixpkgs.nixlore.dev>
In-Reply-To: <323200@nixpkgs.nixlore.dev>
References: <323200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323200#issuecomment-2202940690
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing conversation in the scion dev channel, there was a mention that there are two sqlite implementations that can be switched between as documented here https://docs.scion.org/en/latest/dev/build.html#options

The two options are "real sqlite from c sources" and "pure golang sqlite". The latter is in use by default and could be less reliable than the C sqlite, leading to the above issues.

So I'm experimenting and testing both implementations to see if this issue still occurs.
