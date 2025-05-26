From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stalwart-mail: malloc errors
Date: Mon, 26 May 2025 18:19:51 +0000
Message-ID: <411146.c2910399385@nixpkgs.nixlore.dev>
In-Reply-To: <411146@nixpkgs.nixlore.dev>
References: <411146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411146#issuecomment-2910399385
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @TuxCoder for reporting the issue. Could you try what happens if you replace rust-jemalloc-sys with rust-jemalloc-sys-unprefixed?
