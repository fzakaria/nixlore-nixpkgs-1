From: "zax71" <zax71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gscan2pdf : Build failed (perl5.38.2-gscan2pdf-2.13.3)
Date: Tue, 14 Oct 2025 20:23:50 +0000
Message-ID: <355168.c3403493785@nixpkgs.nixlore.dev>
In-Reply-To: <355168@nixpkgs.nixlore.dev>
References: <355168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355168#issuecomment-3403493785
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reproduced a similar error very recently. It's only just started happening, maybe it's something to do with CMake 4 in #445447?
