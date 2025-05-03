From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "this system does not support the kernel namespaces that are required for sandboxing" when running in nspawn
Date: Sat, 03 May 2025 08:35:03 +0000
Message-ID: <405256.c2863185439@nixpkgs.nixlore.dev>
In-Reply-To: <405256@nixpkgs.nixlore.dev>
References: <405256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405256#issuecomment-2863185439
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will have a play later - my guess would be it should be fine. A full fix should be as simple as doing a /proc overmount before the user namespace is entered, but I'm not sure where that code is.
