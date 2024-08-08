From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport_15: 15.3.7 -> 15.4.11
Date: Thu, 08 Aug 2024 10:39:10 +0000
Message-ID: <333048.c2275502722@nixpkgs.nixlore.dev>
In-Reply-To: <333048@nixpkgs.nixlore.dev>
References: <333048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333048#issuecomment-2275502722
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > applying patch /nix/store/211dqg5s4d1nkbii08lyffvmj0bhc2ml-tsh.patch
> > patching file tool/tsh/common/tsh.go
> > Hunk #1 succeeded at 1194 (offset 110 lines).
> > Running phase: updateAutotoolsGnuConfigScriptsPhase
> > Running phase: configurePhase
> > calling 'preConfigure' function hook '_multioutConfig'
> > Running phase: buildPhase
> > evaling implicit 'preBuild' string hook
> > go: github.com/go-resty/resty/v2@v2.11.0: read "https://proxy.golang.org/github.com/go-resty/resty/v2/@v/v2.11.0.zip": stream error: stream ID 3711; INTERNAL_ERROR; received from peer
> > error: builder for '/nix/store/2s66l2lb6dsfj6jlq1r9dbcp5g55v1aw-teleport-15.4.11-go-modules.drv' failed with exit code 1;

Noticed this. Looks like an intermittent connection error, subsequent `ofborg test teleport` succeeded.
