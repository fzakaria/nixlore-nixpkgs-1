From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-secure-delete: init at 3.1.1
Date: Sun, 07 Apr 2024 06:49:22 +0000
Message-ID: <302269.c2041339788@nixpkgs.nixlore.dev>
In-Reply-To: <302269@nixpkgs.nixlore.dev>
References: <302269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302269#issuecomment-2041339788
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The latest change was already 5 years ago. Do you really want it (for a good reason)? After reading the readme I think `shred` (installed on NixOS by default) should cover its use cases.

does shred really cover all its use cases, i know srm is already packaged but what about sdmem sfill and sswap they apply different techniques though compared to shred.
