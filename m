From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfp: fix build
Date: Thu, 31 Oct 2024 13:42:42 +0000
Message-ID: <352340.c2449875197@nixpkgs.nixlore.dev>
In-Reply-To: <352340@nixpkgs.nixlore.dev>
References: <352340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352340#issuecomment-2449875197
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> distutils was moved to setuptools from python312.

@Bot-wxt1221 I knew, but you didn't provide a reasoning for why you preferred the patch approach :)

> Sorry, I didn't realize the changes below didn't address your request.

No problem, was just surprised and it works :smile: :man_shrugging: 

I still think it would be less fragile to do as upstream and provide `distutils` instead of patching code. But not my hill to die on ;)
