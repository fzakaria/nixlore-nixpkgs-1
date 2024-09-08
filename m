From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sink-rotate: 1.0.4 -> 2.2.0
Date: Sun, 08 Sep 2024 15:16:42 +0000
Message-ID: <326469.c2336723084@nixpkgs.nixlore.dev>
In-Reply-To: <326469@nixpkgs.nixlore.dev>
References: <326469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326469#issuecomment-2336723084
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No, we have to copy the nix expression over.
> 
> Is there some discussion about this I could read up on, please?

Simply due to IFD (import from derivation) not allowed on hydra. So you cannot import nix expressions from fetched source.
