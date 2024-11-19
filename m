From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: 24.3.1 -> 2024.11.01
Date: Tue, 19 Nov 2024 18:25:42 +0000
Message-ID: <355735.c2486444625@nixpkgs.nixlore.dev>
In-Reply-To: <355735@nixpkgs.nixlore.dev>
References: <355735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355735#issuecomment-2486444625
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So Noto Sans Hebrew has had [3 releases](https://github.com/notofonts/notofonts.github.io/commits/main/fonts/NotoSansHebrew) since 2022, 2.003, 2.004, and 3.001.  So in the 24.3.1 version, most of the font files are 2.004, but the [unhinted variable-ttf font](https://github.com/notofonts/notofonts.github.io/commits/40ae54ff25c9e0ad997f62fde48297dd9dfe51c8/fonts/NotoSansHebrew/unhinted/variable-ttf/NotoSansHebrew%5Bwdth%2Cwght%5D.ttf), the one that is packaged, is still from 2.003. AFAICT this file path is also used in the new 2024.11.01 version, but it is the new 3.001 font version. So it seems like it is an upstream (Google) problem, the font or their font build process got an update that broke compatibility with libreoffice somehow.
