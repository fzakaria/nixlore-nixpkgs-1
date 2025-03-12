From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `buildArch` flag to translateLocally for controlling AVX512
Date: Wed, 12 Mar 2025 13:16:47 +0000
Message-ID: <385549.c2717854261@nixpkgs.nixlore.dev>
In-Reply-To: <385549@nixpkgs.nixlore.dev>
References: <385549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385549#issuecomment-2717854261
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the correct solution here is to force baseline x86_64, as that's what an overwhelming majority of packages are built for.
