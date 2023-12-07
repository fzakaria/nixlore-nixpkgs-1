From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wyoming/{faster-whisper,piper}: hook up enable option
Date: Thu, 07 Dec 2023 21:26:42 +0000
Message-ID: <272765.r1771157524@nixpkgs.nixlore.dev>
In-Reply-To: <272765@nixpkgs.nixlore.dev>
References: <272765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272765#pullrequestreview-1771157524
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested this branch on my server: does exactly what I would expect:
``nix
services.wyoming.faster-whisper.servers.<name>.enable = false;
``
now correctly disables a server instance 👍

Reviewed-by: MayNiklas <MayNiklas@users.noreply.github.com>
