From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeular: fix hash
Date: Thu, 07 Dec 2023 03:33:09 +0000
Message-ID: <271571.c1844199675@nixpkgs.nixlore.dev>
In-Reply-To: <271571@nixpkgs.nixlore.dev>
References: <271571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271571#issuecomment-1844199675
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was just bitten by this in a nixpkgs-review. Great that a fix is ready to merge!

Result of `nixpkgs-review pr 271571` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- timeular

Odd that upstream changed the hash. LGTM
