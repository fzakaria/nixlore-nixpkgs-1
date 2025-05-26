From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stalwart-mail: malloc errors
Date: Mon, 26 May 2025 19:55:45 +0000
Message-ID: <411146.c2910547347@nixpkgs.nixlore.dev>
In-Reply-To: <411146@nixpkgs.nixlore.dev>
References: <411146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411146#issuecomment-2910547347
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce it via the NixOS test on x86_64 (modified it to use rocksdb), but no luck. Do you have any clue on what triggers the call to malloc_usable_size?
