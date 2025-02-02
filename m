From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-pidff: 0.0.12 -> 0.1.0
Date: Sun, 02 Feb 2025 04:04:00 +0000
Message-ID: <378723.c2629231658@nixpkgs.nixlore.dev>
In-Reply-To: <378723@nixpkgs.nixlore.dev>
References: <378723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378723#issuecomment-2629231658
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to fail building on 6.13.1 libre kernel due to missing `linux/minmax.h`.
