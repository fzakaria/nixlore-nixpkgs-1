From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dxvk broken: missing libmcfgthread-1.dll, stack overflow while initializing
Date: Wed, 27 Mar 2024 14:44:50 +0000
Message-ID: <283642.c2022955421@nixpkgs.nixlore.dev>
In-Reply-To: <283642@nixpkgs.nixlore.dev>
References: <283642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283642#issuecomment-2022955421
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should avoid using mcfgthread altogether for i686.
