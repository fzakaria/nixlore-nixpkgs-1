From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vesktop-pnpm-deps
Date: Sat, 25 Nov 2023 06:24:51 +0000
Message-ID: <268517.c1826229742@nixpkgs.nixlore.dev>
In-Reply-To: <268517@nixpkgs.nixlore.dev>
References: <268517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268517#issuecomment-1826229742
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex I'm sorry, but what about other cases with using pnpm? It throws this error in dev shell when installing/upgrading. I found `strict-ssl=false` in .npmrc fixes the issue, but is this correct behaviour?
