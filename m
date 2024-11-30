From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vintagestory depends on insecure package dotnet-runtime-wrapped-7.0.20
Date: Sat, 30 Nov 2024 15:58:11 +0000
Message-ID: <360384.c2509016095@nixpkgs.nixlore.dev>
In-Reply-To: <360384@nixpkgs.nixlore.dev>
References: <360384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360384#issuecomment-2509016095
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vintagesotry upstream is built with dotnet 7 (and has only recently migrated from dotnet 4 which was a very involved process for upstream).

For now you'll have to allow the insecure exception for dotnet 7.

There's a thread on the vintagestory forums about dotnet 7:
https://www.vintagestory.at/forums/topic/11608-add-net-8-support/#comment-50071

They may update to a newer dotnet release at some point, but until then, there's nothing else we can do
