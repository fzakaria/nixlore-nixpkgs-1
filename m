From: "fortydeux" <fortydeux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE: Multiple issues on latest unstable
Date: Sun, 16 Feb 2025 19:17:35 +0000
Message-ID: <380479.c2661577380@nixpkgs.nixlore.dev>
In-Reply-To: <380479@nixpkgs.nixlore.dev>
References: <380479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380479#issuecomment-2661577380
X-GitHub-Login: fortydeux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting, back @dchrist22 

Stylix was my next suspicion as well. I'm thinking it's likely an incompatibility between the new Plasma 6.3 release and the current unstable version of Stylix.

Doing a little research from that assumption, I think this is likely related to: danth/stylix#835
