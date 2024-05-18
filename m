From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: set `meta.mainProgram`
Date: Sat, 18 May 2024 16:10:57 +0000
Message-ID: <312448.c2118869325@nixpkgs.nixlore.dev>
In-Reply-To: <312448@nixpkgs.nixlore.dev>
References: <312448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312448#issuecomment-2118869325
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

Thanks for the PR. However, I tend to agree with @eclairevoyant on this issue. In my opinion, having a default program set can be beneficial for practical reasons.

According to the contributing guide:

> Packages like `e2fsprogs` that have multiple executables, none of which can be considered the main program, should not set `meta.mainProgram`.

Could you please elaborate on why `fontforge` should be set as the default program instead of another executable?
