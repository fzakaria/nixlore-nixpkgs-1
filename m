From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.torch: build torch.distributed on darwin
Date: Mon, 31 Mar 2025 07:10:23 +0000
Message-ID: <393885.c2765322985@nixpkgs.nixlore.dev>
In-Reply-To: <393885@nixpkgs.nixlore.dev>
References: <393885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393885#issuecomment-2765322985
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, that also works. I don't really see why these files would be duplicated in $out and $dev anyway. Will have to spot-check whether dependents still build
