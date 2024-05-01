From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.1.8 -> 2.2.1
Date: Wed, 01 May 2024 21:13:40 +0000
Message-ID: <291484.c2089149254@nixpkgs.nixlore.dev>
In-Reply-To: <291484@nixpkgs.nixlore.dev>
References: <291484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291484#issuecomment-2089149254
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're interested, I have a version working on Darwin here: https://github.com/n8henrie/nixpkgs/blob/espanso-darwin-aarch64/pkgs/applications/office/espanso/default.nix

I was surprised to find that I didn't need the inject-wx-on-darwin patch at all, works fine for me without it.

Will also make a few other notes
