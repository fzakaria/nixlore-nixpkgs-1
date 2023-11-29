From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: remove explicit tmpfiles invocation
Date: Wed, 29 Nov 2023 00:32:30 +0000
Message-ID: <269983.c1831000353@nixpkgs.nixlore.dev>
In-Reply-To: <269983@nixpkgs.nixlore.dev>
References: <269983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269983#issuecomment-1831000353
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems like a change in semantics, which should maybe be documented.
> 
> Previously every switch executed this, whereas now, it requires a changed to tmpfiles.d.

This shouldn't be an issue. If the config (i.e. tmpfiles.d) hasn't changed I don't see what tmpfiles should've done previously.
