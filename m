From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 05 Sep 2024 19:49:32 +0000
Message-ID: <331150.c2332514788@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2332514788
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is PR with a fix already, but it hasn't been merged yet - [AvaloniaUI/Avalonia#16835](https://github.com/AvaloniaUI/Avalonia/pull/16835). I'll test it tomorrow.

Awesome :rocket: 

Is there a way to include the patches from that PR, or would we need to package avalonia (#336824) to be able to patch it?

I assume this won't help us until nexusmods-app bumps to an avalonia version that includes https://github.com/AvaloniaUI/Avalonia/pull/16835, and we'll still have to disable `--no-build` in the meantime?
