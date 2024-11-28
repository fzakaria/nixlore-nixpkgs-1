From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: apply upstream patch for NumPy 2
Date: Thu, 28 Nov 2024 06:29:05 +0000
Message-ID: <359735.r2466689614@nixpkgs.nixlore.dev>
In-Reply-To: <359735@nixpkgs.nixlore.dev>
References: <359735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359735#pullrequestreview-2466689614
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have a local WIP that factors boost-python into its own derivation and needed the same patch there to get some dependencies to build.

It didn't occur to me that we'd need that on current staging as well :sweat_smile:.

Reviewed-by: tobim <tobim@users.noreply.github.com>
