From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libselinux: fix build on 32-bit LFS platforms
Date: Sat, 26 Apr 2025 15:09:50 +0000
Message-ID: <391728.c2832307023@nixpkgs.nixlore.dev>
In-Reply-To: <391728@nixpkgs.nixlore.dev>
References: <391728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391728#issuecomment-2832307023
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you forgot to add the `defined(__INO64_T_TYPE)` guard to the header too? (look at the previous hunk in the patch). otherwise it looks correct to me

I guess I did — surprising to me that it built…
