From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: 0.16.0 -> 0.17.0
Date: Thu, 15 May 2025 06:07:58 +0000
Message-ID: <368944.c2882670451@nixpkgs.nixlore.dev>
In-Reply-To: <368944@nixpkgs.nixlore.dev>
References: <368944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368944#issuecomment-2882670451
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like upstream has fixed the underlying issue by not depending on the (removed) repr_simd feature.
We could try to update the package now.
