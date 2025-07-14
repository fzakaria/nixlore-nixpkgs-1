From: "balintbarna" <balintbarna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Mon, 14 Jul 2025 11:27:38 +0000
Message-ID: <351516.c3069129730@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-3069129730
X-GitHub-Login: balintbarna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it doesn't work even with capsysnice set to false.
If it is set to true, I get the permission error. If it is set to false, there are a couple of gamescope log messages and then just `terminate called without an active exception` and it stops running.

This happens specifically when I try to launch a game from steam with the launch arguments `gamescope -- %command%`

If I try to use gamescope outside of steam it works, eg `gamescope -- glxgears`
