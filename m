From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg > 6.0 should have oneVPL enabled
Date: Wed, 11 Sep 2024 03:16:55 +0000
Message-ID: <303074.c2342535855@nixpkgs.nixlore.dev>
In-Reply-To: <303074@nixpkgs.nixlore.dev>
References: <303074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303074#issuecomment-2342535855
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the input @nyanmisaka.

I am now convinced that this is a good idea. I'd like to invite interested users to create a PR against staging that flips the defaults to enable VPL. I'd then need somebody with a legacy GPU to confirm that the result still works for them and then we can merge.
