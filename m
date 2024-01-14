From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: make version part of the interface
Date: Sun, 14 Jan 2024 11:43:59 +0000
Message-ID: <280904.c1890927919@nixpkgs.nixlore.dev>
In-Reply-To: <280904@nixpkgs.nixlore.dev>
References: <280904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280904#issuecomment-1890927919
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this reference also be `version`? I don't currently understand how finalAttrs works in this context.
https://github.com/NixOS/nixpkgs/blob/a5ff0757c8aa0b4be88c866d87ee9824dc9a5239/pkgs/development/libraries/ffmpeg/generic.nix#L343-L347
