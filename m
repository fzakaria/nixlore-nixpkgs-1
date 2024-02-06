From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 202301 -> 202401
Date: Tue, 06 Feb 2024 21:39:55 +0000
Message-ID: <284710.c1930795463@nixpkgs.nixlore.dev>
In-Reply-To: <284710@nixpkgs.nixlore.dev>
References: <284710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284710#issuecomment-1930795463
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently updating does not help:

Ok, thank you for trying.
I wonder why this break specifically on darwin and not on linux...
Hint: https://github.com/grpc/grpc/pull/34663
