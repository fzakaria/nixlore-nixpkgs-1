From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: accept fixed-point function argument
Date: Sat, 22 Jun 2024 19:28:44 +0000
Message-ID: <321791.c2184163670@nixpkgs.nixlore.dev>
In-Reply-To: <321791@nixpkgs.nixlore.dev>
References: <321791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321791#issuecomment-2184163670
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for `finalAttrs` is good, but replacing all occurrence of `rec`, especially those only using `rev = version`, doesn't bring any immediate benefit. See #310373
