From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg_4-full
Date: Thu, 18 Jan 2024 09:55:42 +0000
Message-ID: <281415.c1898151765@nixpkgs.nixlore.dev>
In-Reply-To: <281415@nixpkgs.nixlore.dev>
References: <281415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281415#issuecomment-1898151765
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to the VMAF update by @marsam in https://github.com/NixOS/nixpkgs/pull/274973.

Not a big issue though since ffmpeg_4 is kinda legacy at this point; I think we should simply disable vmaf support for it.

What's your use-case btw?
