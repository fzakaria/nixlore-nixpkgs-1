From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama with CUDA
Date: Wed, 10 Apr 2024 22:12:28 +0000
Message-ID: <303046.c2048524206@nixpkgs.nixlore.dev>
In-Reply-To: <303046@nixpkgs.nixlore.dev>
References: <303046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303046#issuecomment-2048524206
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created pr #303230, which seems to get ollama to compile correctly. However, I don't know if it works correctly and uses cuda at runtime. Any testing of my branch with `accelleration = "cuda";` enabled is much appreciated!
