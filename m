From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing libstdc++ when cross-compiling for `arm-none-eabi*`
Date: Mon, 22 Jan 2024 15:57:56 +0000
Message-ID: <282872.c1904306391@nixpkgs.nixlore.dev>
In-Reply-To: <282872@nixpkgs.nixlore.dev>
References: <282872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282872#issuecomment-1904306391
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am mistaken, libstdcxx is included through a propagated build input.
