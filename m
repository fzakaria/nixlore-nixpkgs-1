From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Sat, 26 Oct 2024 21:09:30 +0000
Message-ID: <351516.c2439737263@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-2439737263
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also the ticket name isn't exactly correct. I use gamescope as a window manager just fine to launch steam. So what you are more saying here is that you cannot launch gamescope in a nested session

It's even more narrow than that, you can't open it, nested, with `capSysNice = true`, due to the FHS bubblewrap.
