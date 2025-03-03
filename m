From: "48cf" <48cf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Mon, 03 Mar 2025 16:41:02 +0000
Message-ID: <386368.c2694968664@nixpkgs.nixlore.dev>
In-Reply-To: <386368@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#issuecomment-2694968664
X-GitHub-Login: 48cf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the additional information about the boot entry could be provided as a comment? It's documented [here](https://github.com/limine-bootloader/limine/blob/v9.x/CONFIG.md) (look for "Locally assignable (non protocol specific) options"), you could use that to make the entry name shorter and provide more information that way.
