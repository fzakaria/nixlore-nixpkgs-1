From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: make supportedFilesystems an attrset
Date: Mon, 19 Feb 2024 08:15:41 +0000
Message-ID: <289856.c1951914550@nixpkgs.nixlore.dev>
In-Reply-To: <289856@nixpkgs.nixlore.dev>
References: <289856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289856#issuecomment-1951914550
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:heavy_check_mark:  Tentatively approved; I have not evaluated any of it, or ran any builds or output from it.

But, already just from reading the `supportedFilesystems` usage, it makes the implementation that much readable.

And, relatedly, shows a usable pattern to make lists that can be removed from after the fact. Helping out with having our cake and eating it too.
