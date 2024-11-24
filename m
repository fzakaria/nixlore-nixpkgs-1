From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sun, 24 Nov 2024 11:31:30 +0000
Message-ID: <354535.c2495952369@nixpkgs.nixlore.dev>
In-Reply-To: <354535@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#issuecomment-2495952369
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know how to exclude forks, but I browsed through the results and randomly picked uses of `runInLinuxVM`. From what I can see nobody assumes that `$out` will be created for them - many have `mkdir -p $out` in their `preVM` script. Of course, in the preVM script `$out` was not created previously, yet. So anyone doing magic there needs to create it anyway.
> 
> I didn't see anyone removing the existing `$out`.

I see. Thank you for checking it out.
