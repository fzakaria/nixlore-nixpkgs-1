From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/generic/setup.sh: extract Make logic
Date: Mon, 09 Feb 2026 20:43:42 +0000
Message-ID: <298838.c3873749185@nixpkgs.nixlore.dev>
In-Reply-To: <298838@nixpkgs.nixlore.dev>
References: <298838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298838#issuecomment-3873749185
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > scriptConfigure means "configure with script" and
>
> But what script is that referring to?
>
> > the existing `cmakeConfigurePhase`
>
> There is no Script here...

Well... I mean `${configureScript}`, which is usually the script in the source called `configure`.

~or we could call it `configureConfigure`...~
