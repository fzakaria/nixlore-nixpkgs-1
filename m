From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sat, 31 Aug 2024 08:27:49 +0000
Message-ID: <331150.c2322827476@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2322827476
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Phew 😓, it wasn't super straightforward , but I managed to properly bisect Avalonia build as well. Here is the PR which broke a build for us - https://github.com/AvaloniaUI/Avalonia/pull/13840.

Thanks for figuring that out! https://github.com/AvaloniaUI/Avalonia/pull/14966 seems to fix an issue caused by that PR... It sounds _kinda_ similar to what we're experiencing here. But it was backported in https://github.com/AvaloniaUI/Avalonia/commit/5a3b9a583ac390b84f4733185b308a0a69eac808 so it may be unrelated.

> I'm going on a short vacation for about a week

Enjoy, and thanks for your help so far!
