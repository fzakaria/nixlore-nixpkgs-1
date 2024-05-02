From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkosi: 20.2 -> 22; use --replace-fail on substituteInPlace
Date: Thu, 02 May 2024 09:55:07 +0000
Message-ID: <297122.c2090062990@nixpkgs.nixlore.dev>
In-Reply-To: <297122@nixpkgs.nixlore.dev>
References: <297122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297122#issuecomment-2090062990
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't figure out yet why the qemu command won't find the image to boot and ends in the uefi shell. As we should get the major version update in before the release, marking the `mkosi-full` package (the one with qemu support) broken for now.
