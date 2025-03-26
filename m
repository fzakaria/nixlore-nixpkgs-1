From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openrgb: cleanup, switch to finalAttrs, add johnrtitor as maintainer
Date: Wed, 26 Mar 2025 05:28:28 +0000
Message-ID: <393303.c2753285837@nixpkgs.nixlore.dev>
In-Reply-To: <393303@nixpkgs.nixlore.dev>
References: <393303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393303#issuecomment-2753285837
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to switch to qt6[^1] altogether, but it seems like only 1.0 releases are compatible[^2]. This is a pretty much non-breaking change, so I decided to go with this as separate PR. CC @liberodark 

![image](https://github.com/user-attachments/assets/717e4147-22af-4862-92c9-9fa7c95bad7d)


[^1]: https://github.com/NixOS/nixpkgs/pull/234185
[^2]: https://github.com/NixOS/nixpkgs/pull/381881
