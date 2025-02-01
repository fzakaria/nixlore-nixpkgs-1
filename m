From: "Nycz-lab" <Nycz-lab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Sat, 01 Feb 2025 23:43:14 +0000
Message-ID: <351516.c2629163985@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-2629163985
X-GitHub-Login: Nycz-lab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok so the slowdowns might be related to this issue: https://github.com/ValveSoftware/steam-for-linux/issues/11446
with LD_PRELOAD="" it seems im not getting any slowdowns anymore or at least not after 30min

Still the sysCapNice Problem persists
