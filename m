From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: siege
Date: Sun, 11 Feb 2024 10:31:34 +0000
Message-ID: <286775.c1937536598@nixpkgs.nixlore.dev>
In-Reply-To: <286775@nixpkgs.nixlore.dev>
References: <286775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286775#issuecomment-1937536598
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux default is gcc anyway, and I guess `clang` conditional is better for typo-checking the option from the Linux side? But if experienced Darwin users think otherwise, the impact from the Linux-gcc point of view is the same, so I have no stake.
