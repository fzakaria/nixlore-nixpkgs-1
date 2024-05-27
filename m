From: "PriceHiller" <PriceHiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: 0.13.0 -> 0.13.1
Date: Mon, 27 May 2024 17:31:56 +0000
Message-ID: <315136.c2133866049@nixpkgs.nixlore.dev>
In-Reply-To: <315136@nixpkgs.nixlore.dev>
References: <315136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315136#issuecomment-2133866049
X-GitHub-Login: PriceHiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @PriceHiller since you did #312630, can you give a look at this one, please?

Works as expected for me. Shouldn't be a breaking change either -- so should be ok.

Hashes match tags.

I'm going to guess that the `Darwin x86_64` builds are still broken. (Which #312936 set out to remove -- seems to have stalled though)
