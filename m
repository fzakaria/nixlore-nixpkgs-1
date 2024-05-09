From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: 2023-12-24 -> 2024-03-08, use nix_2_20
Date: Thu, 09 May 2024 22:37:36 +0000
Message-ID: <297392.c2103556241@nixpkgs.nixlore.dev>
In-Reply-To: <297392@nixpkgs.nixlore.dev>
References: <297392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297392#issuecomment-2103556241
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe pinning 2.19 may have been intentional due to [breakage in Nix 2.20](https://github.com/NixOS/nix/issues/9961#issuecomment-1949315154)? Using Nix 2.20 with Hydra gave me [extremely unhelpful errors](https://60228.dev/@leo/112413449703903627).
