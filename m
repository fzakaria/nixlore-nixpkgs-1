From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.config.permittedInsecurePackages cannot be set in multiple files at the same time
Date: Wed, 25 Dec 2024 02:07:24 +0000
Message-ID: <356739.c2561546612@nixpkgs.nixlore.dev>
In-Reply-To: <356739@nixpkgs.nixlore.dev>
References: <356739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356739#issuecomment-2561546612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug in the type and its merging which is likely in this https://github.com/NixOS/nixpkgs/blob/d70bd19e0a38ad4790d3913bf08fcbfc9eeca507/nixos/modules/misc/nixpkgs.nix#L22 or a close line.

Either we probably merge lists in that line or a add another special casing.

> I was wondering why its just explictly this config, but it probably makes sense from a security perspective.

No, this is wrong.
