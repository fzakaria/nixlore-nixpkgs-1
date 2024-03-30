From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dxvk broken: missing libmcfgthread-1.dll, stack overflow while initializing
Date: Sat, 30 Mar 2024 02:10:17 +0000
Message-ID: <283642.c2027880257@nixpkgs.nixlore.dev>
In-Reply-To: <283642@nixpkgs.nixlore.dev>
References: <283642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283642#issuecomment-2027880257
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should avoid using mcfgthread altogether for i686.

The plan is to drop it completely for both i686 and x86_64. I just want to confirm that DXVK 1.10.3 still builds, so I can continue using the same script for both versions.
