From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] arrow-cpp: 17.0.0 -> 18.0.0
Date: Tue, 05 Nov 2024 05:28:08 +0000
Message-ID: <351868.c2456266290@nixpkgs.nixlore.dev>
In-Reply-To: <351868@nixpkgs.nixlore.dev>
References: <351868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351868#issuecomment-2456266290
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! @cpcloud can you set the default for `enableJemalloc` to `false` for arm hosts? IIRC upstream did the same just before 18.0.0 was released.
