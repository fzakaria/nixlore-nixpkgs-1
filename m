From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: auto-editor
Date: Wed, 05 Jun 2024 18:40:33 +0000
Message-ID: <317015.c2150717910@nixpkgs.nixlore.dev>
In-Reply-To: <317015@nixpkgs.nixlore.dev>
References: <317015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317015#issuecomment-2150717910
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest `auto-editor` requires `pyav==12.1.0`, so another package update is required (latest we have is 11.0.0).
Also, it pulls in a dep for a statically compiled FFmpeg, `ae-ffmpeg`.

Project TOML can be found [here](https://github.com/WyattBlue/auto-editor/blob/master/pyproject.toml#L11-L14)
