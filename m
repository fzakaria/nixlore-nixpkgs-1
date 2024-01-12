From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Fri, 12 Jan 2024 19:56:54 +0000
Message-ID: <279879.c1889874044@nixpkgs.nixlore.dev>
In-Reply-To: <279879@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#issuecomment-1889874044
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason pywerview can't be build with the custom impacket even if it technically fits its version requirements. I even tried to add pythonRelaxDepsHook inside pywerview override in netexec, but the error continues.

I changed the version metadata in the custom `impacket` from `0.12.0.dev1` to `0.12.0` and this seems to have do the trick.
