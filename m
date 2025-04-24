From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC tests failing on `aarch64-linux`
Date: Thu, 24 Apr 2025 16:21:58 +0000
Message-ID: <401485.c2828196192@nixpkgs.nixlore.dev>
In-Reply-To: <401485@nixpkgs.nixlore.dev>
References: <401485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401485#issuecomment-2828196192
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's surprising here is that the same tests, without enabling 3D acceleration run just fine on `x86_64-linux`. Now, one variable between this is that my x86 system has a dGPU while none of my aarch64 systems have one. While this is a variable, I don't think a GPU needs to be dedicated. Mainly because COSMIC works just fine on my aforementioned Rock 5 Model B with GPU acceleration using the Panthor driver from Mesa.
