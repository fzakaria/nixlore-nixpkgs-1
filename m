From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager: SPICE console no longer works
Date: Wed, 15 Nov 2023 18:33:12 +0000
Message-ID: <267579.c1813053131@nixpkgs.nixlore.dev>
In-Reply-To: <267579@nixpkgs.nixlore.dev>
References: <267579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267579#issuecomment-1813053131
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that reverting https://github.com/NixOS/nixpkgs/commit/ba1389029e2e9933b514fb1a8123c7c0eeb8ae47 fixes the issue.
