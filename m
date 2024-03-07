From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo,rustc: 1.75.0 -> 1.76.0
Date: Thu, 07 Mar 2024 09:28:38 +0000
Message-ID: <289940.c1983087389@nixpkgs.nixlore.dev>
In-Reply-To: <289940@nixpkgs.nixlore.dev>
References: <289940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289940#issuecomment-1983087389
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I see relatively lots of packages failing to build with
> the parameter type `T` may not live long enough

For example, `hmm`: https://hydra.nixos.org/build/251973802

/cc the staging-next PR  #292500
