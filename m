From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: fix darwin build
Date: Fri, 16 Aug 2024 17:08:16 +0000
Message-ID: <324666.c2293860497@nixpkgs.nixlore.dev>
In-Reply-To: <324666@nixpkgs.nixlore.dev>
References: <324666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324666#issuecomment-2293860497
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Fixed nixfmt complaints in apsw.
> 
> I don't think its fixed. Did you use the right formatter?

I was using `nixfmt` package version 0.6.0 that I installed manually.

Now I ran it from inside `nix-shell`. It should be ok.
