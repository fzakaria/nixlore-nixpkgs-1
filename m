From: "moleculezz" <moleculezz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfstudio: added version 2024.0.0
Date: Thu, 24 Oct 2024 12:44:56 +0000
Message-ID: <309526.c2435197092@nixpkgs.nixlore.dev>
In-Reply-To: <309526@nixpkgs.nixlore.dev>
References: <309526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309526#issuecomment-2435197092
X-GitHub-Login: moleculezz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> { pdfstudioFlake, ... }:
> {
>   environment.systemPackages = [ (import pdfstudio2024 { system = "x86_64-linux"; config.allowUnfree = true; }).pdfstudio2024 ];
> }
> ```

Should be `[( import pdfstudioFlake { ....`
