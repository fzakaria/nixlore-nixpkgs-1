From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vim (when neovim is broken)
Date: Wed, 11 Dec 2024 15:10:22 +0000
Message-ID: <363307.c2536267842@nixpkgs.nixlore.dev>
In-Reply-To: <363307@nixpkgs.nixlore.dev>
References: <363307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363307#issuecomment-2536267842
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a patch for this but it didn't seem worth merging. I have revisited it and it should be ok but I need to test it first. Remove the hook if you can fork nixpkgs and you should be fine.
