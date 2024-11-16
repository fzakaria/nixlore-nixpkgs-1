From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] osu-lazer{,-bin}: 2024.1009.1 -> 2024.1115.3
Date: Sat, 16 Nov 2024 08:30:05 +0000
Message-ID: <356157.c2480478197@nixpkgs.nixlore.dev>
In-Reply-To: <356157@nixpkgs.nixlore.dev>
References: <356157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356157#issuecomment-2480478197
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please squash the commits that update the same package? For example your commits could look like:
- osu-lazer: 2024.1009.1 -> 2024.1115.3
- osu-lazer-bin: 2024.1009.1 -> 2024.1115.3
- osu-lazer{,-bin}: add Guanran928 as maintainer
