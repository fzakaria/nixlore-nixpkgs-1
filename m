From: "charlycoste" <charlycoste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: add nssTools as a runtime dependency
Date: Sun, 07 Jan 2024 13:17:59 +0000
Message-ID: <279252.c1880057977@nixpkgs.nixlore.dev>
In-Reply-To: <279252@nixpkgs.nixlore.dev>
References: <279252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279252#issuecomment-1880057977
X-GitHub-Login: charlycoste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a little problem to solve before removing "draft" status : as the command is wrapped, it calls itself ".symfony-wrapped" in warning messages.

![Capture d’écran du 2024-01-07 14-10-19](https://github.com/NixOS/nixpkgs/assets/352634/df3a1ef6-19ab-4d67-84c7-f540237a0307)

I would like it to write "symfony" instead of ".symfony-wrapped". Do I need to patch the source code, or is there something I can add when using `wrapProgram` ?
