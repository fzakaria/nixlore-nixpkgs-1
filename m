From: "66Leo66" <66Leo66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: allow selecting qt5 or 6 and gtk3 or 4
Date: Sat, 09 Mar 2024 11:12:23 +0000
Message-ID: <292148.c1986827860@nixpkgs.nixlore.dev>
In-Reply-To: <292148@nixpkgs.nixlore.dev>
References: <292148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292148#issuecomment-1986827860
X-GitHub-Login: 66Leo66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just upgraded to KDE 6, got a broken vivaldi and finally managed to bring it up using `vivaldi --disable-features=AllowQt`.

What's the suggested local fix before this gets merged (if it eventually will be)? And btw, shouldn't we land a fix asap, even if it's hacky, so that users won't face a broken browser after updating? (At least that what my understanding of distribution packaging's job...)
