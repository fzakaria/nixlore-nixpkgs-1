From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sun, 17 Nov 2024 11:11:51 +0000
Message-ID: <349360.c2481188633@nixpkgs.nixlore.dev>
In-Reply-To: <349360@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#issuecomment-2481188633
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > that would require unpacking in the fod, which I was afraid to do
> 
> Is there any particular reason you were "afraid" to do it?

I wanted to do the minimum possible processing in the staging phase, to lower the possibility of messing something up in the implementation.
