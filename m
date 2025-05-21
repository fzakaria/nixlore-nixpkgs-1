From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghidra: gdb does not work
Date: Wed, 21 May 2025 15:05:03 +0000
Message-ID: <408548.c2898301311@nixpkgs.nixlore.dev>
In-Reply-To: <408548@nixpkgs.nixlore.dev>
References: <408548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408548#issuecomment-2898301311
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [vringar](https://github.com/vringar) originally suggested this approach in https://github.com/NixOS/nixpkgs/pull/398970#issuecomment-2807604679. Not sure why it wasn’t completed - maybe some other features or plugins break?

This should probably be fixed inside the main ghidra package and not the withExtension wrapper though.
