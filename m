From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mycli: disable checkPhase to fix build
Date: Sat, 19 Oct 2024 08:37:59 +0000
Message-ID: <349710.c2423696149@nixpkgs.nixlore.dev>
In-Reply-To: <349710@nixpkgs.nixlore.dev>
References: <349710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349710#issuecomment-2423696149
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The check was already disabled, but something broke it in master (probably a staging update)

Here's the log trying to build it from `nixos-unstable`/`master` without this patch:

https://termbin.com/ujs0
