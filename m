From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong cpu assumptions for x86_64-linux
Date: Sat, 07 Dec 2024 11:56:00 +0000
Message-ID: <362784.c2525085503@nixpkgs.nixlore.dev>
In-Reply-To: <362784@nixpkgs.nixlore.dev>
References: <362784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362784#issuecomment-2525085503
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OH my fault it doesn't mention SSE2. I had wrong memories and when I reproduced the situation I found it's about AVX/SSE3... that I found missing.
